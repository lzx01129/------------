import { common } from '@kit.AbilityKit';
import { Book } from '../model/Book';
import { OnlineBook, OnlineAddResult } from '../model/OnlineBook';
import { BookRepository } from '../database/BookRepository';
import { BookApi } from '../service/BookApi';
import { DEFAULT_BOOKS_API_URL } from '../config/AppConfig';

/**
 * 书架 ViewModel：持有页面可观察的图书列表，封装全部业务动作。
 * 每次写库成功后重新查询并整体替换 books，@ObjectLink 会驱动书架与“我的”同步刷新。
 * 同时管理在线找书状态（接口地址、关键字、加载/错误/结果、加入书架提示）。
 */
@Observed
export class BookshelfViewModel {
  books: Book[] = [];
  isLoading: boolean = false;
  loadError: string = '';
  actionError: string = '';
  private repository: BookRepository = BookRepository.getInstance();
  private initialized: boolean = false;

  // ---------- 在线找书状态 ----------
  onlineApiUrl: string = DEFAULT_BOOKS_API_URL;
  onlineKeyword: string = '';
  lastOnlineKeyword: string = '';
  onlineBooks: OnlineBook[] = [];
  onlineResults: OnlineBook[] = [];
  onlineLoading: boolean = false;
  onlineError: string = '';
  onlineHasSearched: boolean = false;
  onlineActionMessage: string = '';
  onlineActionType: string = '';

  async init(context: common.UIAbilityContext): Promise<void> {
    if (this.initialized || this.isLoading) {
      return;
    }
    this.isLoading = true;
    this.loadError = '';
    try {
      await this.repository.init(context);
      this.books = await this.repository.queryAll();
      this.initialized = true;
    } catch (error) {
      this.loadError = '书架数据加载失败，请退出应用后重试。';
    } finally {
      this.isLoading = false;
    }
  }

  get totalCount(): number {
    return this.books.length;
  }

  get readCount(): number {
    let count = 0;
    for (let i = 0; i < this.books.length; i++) {
      if (this.books[i].isRead) {
        count++;
      }
    }
    return count;
  }

  get unreadCount(): number {
    return this.totalCount - this.readCount;
  }

  get readPercent(): number {
    if (this.totalCount === 0) {
      return 0;
    }
    return Math.round((this.readCount * 100) / this.totalCount);
  }

  getBooksBy(keyword: string, filter: string): Book[] {
    const key = keyword.trim().toLowerCase();
    return this.books.filter((book: Book) => {
      const matchKeyword = key.length === 0 || book.title.toLowerCase().includes(key);
      let matchFilter = true;
      if (filter === 'read') {
        matchFilter = book.isRead;
      } else if (filter === 'unread') {
        matchFilter = !book.isRead;
      }
      return matchKeyword && matchFilter;
    });
  }

  async addBook(title: string, author: string): Promise<Book | null> {
    const cleanTitle = title.trim();
    const cleanAuthor = author.trim();
    if (cleanTitle.length === 0 || cleanAuthor.length === 0) {
      return null;
    }
    this.actionError = '';
    try {
      const created = await this.repository.insertBook(cleanTitle, cleanAuthor);
      this.books = await this.repository.queryAll();
      return created;
    } catch (error) {
      this.actionError = '上架失败，请稍后重试。';
      return null;
    }
  }

  async toggleReadState(id: number): Promise<boolean> {
    let target: Book | null = null;
    for (let i = 0; i < this.books.length; i++) {
      if (this.books[i].id === id) {
        target = this.books[i];
        break;
      }
    }
    if (target === null) {
      return false;
    }
    this.actionError = '';
    try {
      await this.repository.updateReadState(id, !target.isRead);
      this.books = await this.repository.queryAll();
      return true;
    } catch (error) {
      this.actionError = '更新阅读状态失败，请稍后重试。';
      return false;
    }
  }

  async removeBook(id: number): Promise<boolean> {
    this.actionError = '';
    try {
      await this.repository.deleteBook(id);
      this.books = await this.repository.queryAll();
      return true;
    } catch (error) {
      this.actionError = '删除失败，请稍后重试。';
      return false;
    }
  }

  // ---------- 在线找书动作 ----------

  private filterOnlineBooks(keyword: string): OnlineBook[] {
    const key = keyword.trim().toLowerCase();
    return this.onlineBooks.filter((book: OnlineBook) => {
      return key.length === 0 || book.title.toLowerCase().includes(key);
    });
  }

  private normalizeOnlineError(message: string): string {
    if (message.startsWith('HTTP_ERROR:')) {
      return message.substring('HTTP_ERROR:'.length).trim();
    }
    if (message.startsWith('PARSE_ERROR:')) {
      return message.substring('PARSE_ERROR:'.length).trim();
    }
    if (message.startsWith('SCHEMA_ERROR:')) {
      return message.substring('SCHEMA_ERROR:'.length).trim();
    }
    return `无法连接书目服务（${message}），请检查接口地址和网络连接。`;
  }

  private formatBookId(id: number): string {
    return id.toString().padStart(3, '0');
  }

  /**
   * 点击“检索”：按当前输入框关键字发起一次网络请求，成功后按书名筛选。
   */
  async searchOnline(): Promise<void> {
    this.lastOnlineKeyword = this.onlineKeyword.trim();
    await this.loadOnlineBooks(this.lastOnlineKeyword);
  }

  /**
   * 失败后点击“重试”：沿用上一次请求的关键字，重新发起网络请求。
   */
  async retryOnline(): Promise<void> {
    await this.loadOnlineBooks(this.lastOnlineKeyword);
  }

  private async loadOnlineBooks(keyword: string): Promise<void> {
    if (this.onlineLoading) {
      return;
    }
    this.onlineLoading = true;
    this.onlineError = '';
    this.onlineActionMessage = '';
    this.onlineActionType = '';
    this.onlineHasSearched = true;
    try {
      const books = await BookApi.fetchBooks(this.onlineApiUrl.trim());
      this.onlineBooks = books;
      this.onlineResults = this.filterOnlineBooks(keyword);
      console.info(`[OnlineSearch] SUCCESS keyword=${keyword} total=${books.length} matched=${this.onlineResults.length}`);
    } catch (error) {
      const err = error as Error;
      const detail: string = err.message !== undefined && err.message.length > 0 ? err.message : '未知网络错误';
      this.onlineError = this.normalizeOnlineError(detail);
      this.onlineResults = [];
      console.error(`[OnlineSearch] FAILED keyword=${keyword} reason=${detail}`);
    } finally {
      this.onlineLoading = false;
    }
  }

  isInShelf(onlineId: string): boolean {
    for (let i = 0; i < this.books.length; i++) {
      if (this.books[i].onlineId === onlineId) {
        return true;
      }
    }
    return false;
  }

  /**
   * 把在线书目写入本地 books 表：按 online_id 查询去重；
   * 已存在时不插入、不改动原记录，返回 duplicate=true 及原记录编号。
   */
  async addOnlineBook(onlineBook: OnlineBook): Promise<OnlineAddResult> {
    this.onlineActionMessage = '';
    this.onlineActionType = '';
    try {
      const existing = await this.repository.findByOnlineId(onlineBook.id);
      if (existing !== null) {
        const message = `《${onlineBook.title}》已在书架中，已保留原记录（本地编号 #${this.formatBookId(existing.id)}）。`;
        this.onlineActionMessage = message;
        this.onlineActionType = 'duplicate';
        console.info(`[OnlineSearch] ADD_DUPLICATE onlineId=${onlineBook.id} keptBookId=${existing.id}`);
        return new OnlineAddResult(false, true, existing.id, message);
      }

      const created = await this.repository.insertOnlineBook(onlineBook.id, onlineBook.title, onlineBook.author);
      this.books = await this.repository.queryAll();
      const message = `已加入书架：《${created.title}》，本地编号 #${this.formatBookId(created.id)}。`;
      this.onlineActionMessage = message;
      this.onlineActionType = 'success';
      console.info(`[OnlineSearch] ADD_SUCCESS onlineId=${onlineBook.id} bookId=${created.id}`);
      return new OnlineAddResult(true, false, created.id, message);
    } catch (error) {
      const err = error as Error;
      const detail: string = err.message !== undefined && err.message.length > 0 ? err.message : '未知错误';
      const message = `加入书架失败：${detail}`;
      this.onlineActionMessage = message;
      this.onlineActionType = 'error';
      console.error(`[OnlineSearch] ADD_FAILED onlineId=${onlineBook.id} reason=${detail}`);
      return new OnlineAddResult(false, false, -1, message);
    }
  }
}