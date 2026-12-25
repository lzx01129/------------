import { http } from '@kit.NetworkKit';
import { OnlineBook } from '../model/OnlineBook';
import { BOOK_API_CONNECT_TIMEOUT, BOOK_API_READ_TIMEOUT } from '../config/AppConfig';

interface OnlineBookJson {
  id?: string;
  title?: string;
  author?: string;
}

/**
 * 在线书目接口：使用 ArkTS 发起 HTTP GET，解析 UTF-8 编码的 books.json。
 * 失败时通过 console.error 输出统一前缀 [BookApi]，便于在 DevEco Log 中定位原因：
 * CONFIG_ERROR（地址格式错误）、HTTP_ERROR（状态码非 2xx）、PARSE_ERROR（JSON 解析失败）、
 * SCHEMA_ERROR（不是有效书目数组）、REQUEST_FAILED（超时、连接失败等网络异常）。
 */
export class BookApi {
  static async fetchBooks(url: string): Promise<OnlineBook[]> {
    const target = url.trim();
    if (target.length === 0 || (!target.startsWith('http://') && !target.startsWith('https://'))) {
      console.error(`[BookApi] CONFIG_ERROR url=${target} reason=接口地址必须以 http:// 或 https:// 开头`);
      throw new Error('接口地址格式不正确，请以 http:// 或 https:// 开头。');
    }

    const request = http.createHttp();
    try {
      console.info(`[BookApi] REQUEST_START method=GET url=${target}`);
      const response = await request.request(target, {
        method: http.RequestMethod.GET,
        expectDataType: http.HttpDataType.STRING,
        connectTimeout: BOOK_API_CONNECT_TIMEOUT,
        readTimeout: BOOK_API_READ_TIMEOUT,
        header: {
          'Accept': 'application/json'
        }
      });

      const status: number = response.responseCode;
      if (status < 200 || status >= 300) {
        throw new Error(`HTTP_ERROR: 服务器返回 HTTP ${status}`);
      }

      const raw: string = typeof response.result === 'string' ? response.result : JSON.stringify(response.result);
      let parsed: OnlineBookJson[] = [];
      try {
        parsed = JSON.parse(raw) as OnlineBookJson[];
      } catch (parseError) {
        throw new Error('PARSE_ERROR: 返回内容不是有效的 JSON 数据');
      }

      if (!Array.isArray(parsed)) {
        throw new Error('SCHEMA_ERROR: 书目数据应为 JSON 数组');
      }

      const books: OnlineBook[] = [];
      for (let i = 0; i < parsed.length; i++) {
        const item = parsed[i];
        if (item === null || item === undefined) {
          continue;
        }
        const id: string = typeof item.id === 'string' ? item.id.trim() : '';
        const title: string = typeof item.title === 'string' ? item.title.trim() : '';
        const author: string = typeof item.author === 'string' ? item.author.trim() : '';
        if (id.length === 0 || title.length === 0 || author.length === 0) {
          console.info(`[BookApi] SKIP_INVALID_ITEM index=${i}`);
          continue;
        }
        books.push(new OnlineBook(id, title, author));
      }

      if (books.length === 0) {
        throw new Error('SCHEMA_ERROR: 未解析到有效的书目对象');
      }

      console.info(`[BookApi] REQUEST_SUCCESS url=${target} status=${status} count=${books.length}`);
      return books;
    } catch (error) {
      const err = error as Error;
      const message: string = err.message !== undefined && err.message.length > 0 ? err.message : '未知网络异常';
      console.error(`[BookApi] REQUEST_FAILED url=${target} reason=${message}`);
      throw new Error(message);
    } finally {
      request.destroy();
    }
  }
}