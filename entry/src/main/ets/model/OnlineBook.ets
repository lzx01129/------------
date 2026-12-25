/**
 * 在线书目模型：对应 books.json 中的 { id, title, author }。
 * id 为在线书目唯一编号（如 B01），加入本地书架后用于去重。
 */
export class OnlineBook {
  id: string;
  title: string;
  author: string;

  constructor(id: string, title: string, author: string) {
    this.id = id;
    this.title = title;
    this.author = author;
  }
}

/**
 * 在线书目加入书架的结果。
 */
export class OnlineAddResult {
  success: boolean;
  duplicate: boolean;
  bookId: number;
  message: string;

  constructor(success: boolean, duplicate: boolean, bookId: number, message: string) {
    this.success = success;
    this.duplicate = duplicate;
    this.bookId = bookId;
    this.message = message;
  }
}