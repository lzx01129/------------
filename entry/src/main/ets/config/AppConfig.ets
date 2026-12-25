/**
 * 应用配置：在线书目接口地址默认值。
 * 真机运行时，将下面的 IP 改为运行静态 HTTP 服务的电脑局域网 IP；
 * 也可以在“在线找书”页面顶部的接口地址输入框中临时修改，无需重新编译。
 */
export const DEFAULT_BOOKS_API_URL: string = 'http://10.160.230.104:8080/books.json';
export const BOOK_API_CONNECT_TIMEOUT: number = 8000;
export const BOOK_API_READ_TIMEOUT: number = 8000;