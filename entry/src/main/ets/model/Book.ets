/**
 * 图书数据模型：与 RelationalStore 中 books 表一一对应。
 * onlineId 为在线书目编号（如 B01）：手动上架的书为空字符串，在线加入的书用于按 id 去重。
 */
export class Book {
  id: number;
  title: string;
  author: string;
  isRead: boolean;
  createdAt: number;
  onlineId: string;

  constructor(id: number, title: string, author: string, isRead: boolean, createdAt: number,
    onlineId: string = '') {
    this.id = id;
    this.title = title;
    this.author = author;
    this.isRead = isRead;
    this.createdAt = createdAt;
    this.onlineId = onlineId;
  }
}