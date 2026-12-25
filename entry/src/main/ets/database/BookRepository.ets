import { relationalStore } from '@kit.ArkData';
import { common } from '@kit.AbilityKit';
import { Book } from '../model/Book';

const STORE_CONFIG: relationalStore.StoreConfig = {
  name: 'Bookshelf.db',
  securityLevel: relationalStore.SecurityLevel.S1
};

const TABLE_NAME = 'books';
const CREATE_TABLE_SQL = 'CREATE TABLE IF NOT EXISTS books (' +
  'id INTEGER PRIMARY KEY AUTOINCREMENT, ' +
  'title TEXT NOT NULL, ' +
  'author TEXT NOT NULL, ' +
  'is_read INTEGER NOT NULL DEFAULT 0, ' +
  'created_at INTEGER NOT NULL, ' +
  'online_id TEXT)';
// 兼容实验一旧版数据库：旧表没有 online_id 列时执行 ALTER，已存在时忽略异常。
const ALTER_ADD_ONLINE_ID_SQL = 'ALTER TABLE books ADD COLUMN online_id TEXT';
// SQLite 的 UNIQUE 索引允许多个 NULL，手动上架的本地书不填写 online_id，不受影响。
const CREATE_ONLINE_ID_INDEX_SQL = 'CREATE UNIQUE INDEX IF NOT EXISTS idx_books_online_id ON books (online_id)';
const QUERY_COLUMNS: string[] = ['id', 'title', 'author', 'is_read', 'created_at', 'online_id'];

/**
 * 数据访问层：只负责 RelationalStore 的建库、增删改查。
 * 单例保证整个应用共用同一个 RdbStore 连接。
 */
export class BookRepository {
  private static readonly instance: BookRepository = new BookRepository();
  private store: relationalStore.RdbStore | null = null;

  static getInstance(): BookRepository {
    return BookRepository.instance;
  }

  async init(context: common.UIAbilityContext): Promise<void> {
    if (this.store !== null) {
      return;
    }
    const store = await relationalStore.getRdbStore(context, STORE_CONFIG);
    await store.executeSql(CREATE_TABLE_SQL);
    try {
      await store.executeSql(ALTER_ADD_ONLINE_ID_SQL);
      console.info('[BookRepository] migration=add_online_id success');
    } catch (error) {
      // 新库建表时已经包含 online_id，或旧库已经完成迁移，这里可以安全忽略。
      console.info('[BookRepository] migration=add_online_id skipped, column already exists');
    }
    await store.executeSql(CREATE_ONLINE_ID_INDEX_SQL);
    this.store = store;
  }

  private requireStore(): relationalStore.RdbStore {
    if (this.store === null) {
      throw new Error('BookRepository 尚未初始化');
    }
    return this.store;
  }

  private readBook(resultSet: relationalStore.ResultSet): Book {
    const id = resultSet.getLong(resultSet.getColumnIndex('id'));
    const title = resultSet.getString(resultSet.getColumnIndex('title'));
    const author = resultSet.getString(resultSet.getColumnIndex('author'));
    const isRead = resultSet.getLong(resultSet.getColumnIndex('is_read')) === 1;
    const createdAt = resultSet.getLong(resultSet.getColumnIndex('created_at'));
    let onlineId = '';
    const onlineIdIndex = resultSet.getColumnIndex('online_id');
    if (onlineIdIndex >= 0 && !resultSet.isColumnNull(onlineIdIndex)) {
      onlineId = resultSet.getString(onlineIdIndex);
    }
    return new Book(id, title, author, isRead, createdAt, onlineId);
  }

  async queryAll(): Promise<Book[]> {
    const store = this.requireStore();
    const predicates = new relationalStore.RdbPredicates(TABLE_NAME);
    // id 由 AUTOINCREMENT 生成，递增顺序与上架时间一致，最新的书排在最前面。
    predicates.orderByDesc('id');
    const resultSet = await store.query(predicates, QUERY_COLUMNS);
    const books: Book[] = [];
    try {
      while (resultSet.goToNextRow()) {
        books.push(this.readBook(resultSet));
      }
    } finally {
      resultSet.close();
    }
    return books;
  }

  async findByOnlineId(onlineId: string): Promise<Book | null> {
    const cleanId = onlineId.trim();
    if (cleanId.length === 0) {
      return null;
    }
    const store = this.requireStore();
    const predicates = new relationalStore.RdbPredicates(TABLE_NAME);
    predicates.equalTo('online_id', cleanId);
    const resultSet = await store.query(predicates, QUERY_COLUMNS);
    let found: Book | null = null;
    try {
      if (resultSet.goToFirstRow()) {
        found = this.readBook(resultSet);
      }
    } finally {
      resultSet.close();
    }
    return found;
  }

  async insertBook(title: string, author: string): Promise<Book> {
    const store = this.requireStore();
    const createdAt = Date.now();
    const values: relationalStore.ValuesBucket = {
      'title': title,
      'author': author,
      'is_read': 0,
      'created_at': createdAt
    };
    const id = await store.insert(TABLE_NAME, values);
    if (id <= 0) {
      throw new Error('写入数据库失败，未获得有效的图书编号');
    }
    return new Book(id, title, author, false, createdAt, '');
  }

  async insertOnlineBook(onlineId: string, title: string, author: string): Promise<Book> {
    const store = this.requireStore();
    const createdAt = Date.now();
    const values: relationalStore.ValuesBucket = {
      'title': title,
      'author': author,
      'is_read': 0,
      'created_at': createdAt,
      'online_id': onlineId
    };
    const id = await store.insert(TABLE_NAME, values);
    if (id <= 0) {
      throw new Error('写入数据库失败，未获得有效的图书编号');
    }
    return new Book(id, title, author, false, createdAt, onlineId);
  }

  async updateReadState(id: number, isRead: boolean): Promise<number> {
    const store = this.requireStore();
    const values: relationalStore.ValuesBucket = {
      'is_read': isRead ? 1 : 0
    };
    const predicates = new relationalStore.RdbPredicates(TABLE_NAME);
    predicates.equalTo('id', id);
    return await store.update(values, predicates);
  }

  async deleteBook(id: number): Promise<number> {
    const store = this.requireStore();
    const predicates = new relationalStore.RdbPredicates(TABLE_NAME);
    predicates.equalTo('id', id);
    return await store.delete(predicates);
  }
}