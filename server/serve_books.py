#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""实验二测试数据静态 HTTP 服务。

用法：
    python serve_books.py            # 默认监听 0.0.0.0:8080
    python serve_books.py 9000       # 自定义端口

启动后在同一局域网内的手机浏览器或应用访问：
    http://<电脑局域网IP>:8080/books.json
"""
import socket
import sys
from http.server import SimpleHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path

ROOT = Path(__file__).resolve().parent
PORT = int(sys.argv[1]) if len(sys.argv) > 1 else 8080


class BookHandler(SimpleHTTPRequestHandler):
    def __init__(self, *args, **kwargs):
        super().__init__(*args, directory=str(ROOT), **kwargs)

    def guess_type(self, path):
        if str(path).lower().endswith('.json'):
            return 'application/json; charset=utf-8'
        return super().guess_type(path)

    def end_headers(self):
        self.send_header('Cache-Control', 'no-store')
        super().end_headers()

    def log_message(self, fmt, *args):
        sys.stdout.write('[%s] %s\n' % (self.log_date_time_string(), fmt % args))
        sys.stdout.flush()


def local_ips():
    ips = set()
    try:
        for info in socket.getaddrinfo(socket.gethostname(), None, socket.AF_INET):
            ip = info[4][0]
            if not ip.startswith('127.'):
                ips.add(ip)
    except OSError:
        pass
    # 通过 UDP 连接获取默认出口网卡 IP（不会真正发送数据包）
    try:
        sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
        sock.connect(('8.8.8.8', 80))
        ips.add(sock.getsockname()[0])
        sock.close()
    except OSError:
        pass
    return sorted(ips)


def main():
    server = ThreadingHTTPServer(('0.0.0.0', PORT), BookHandler)
    print('=' * 58)
    print(' 实验二 测试书目静态 HTTP 服务已启动')
    print(f' 测试文件：{ROOT / "books.json"}')
    print(f' 本机地址：http://127.0.0.1:{PORT}/books.json')
    for ip in local_ips():
        print(f' 局域网地址：http://{ip}:{PORT}/books.json')
    print(' 手机需与电脑处于同一 Wi-Fi / 热点，按 Ctrl+C 停止服务。')
    print('=' * 58)
    sys.stdout.flush()
    try:
        server.serve_forever()
    except KeyboardInterrupt:
        print('\n服务已停止。')
    finally:
        server.server_close()


if __name__ == '__main__':
    main()