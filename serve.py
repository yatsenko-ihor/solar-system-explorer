#!/usr/bin/env python3
"""Локальний сервер для сцени: python3 serve.py [порт]."""
import os
import sys
from functools import partial
from http.server import SimpleHTTPRequestHandler, ThreadingHTTPServer


class Server(ThreadingHTTPServer):
    # Стандартна черга (5) мала: браузер тягне десятки файлів одночасно.
    request_queue_size = 128


class Handler(SimpleHTTPRequestHandler):
    extensions_map = {**SimpleHTTPRequestHandler.extensions_map,
                      '.js': 'text/javascript', '.wasm': 'application/wasm', '.glb': 'model/gltf-binary'}

    def end_headers(self):
        self.send_header('Cache-Control', 'no-cache')
        super().end_headers()


port = int(sys.argv[1]) if len(sys.argv) > 1 else 8000
root = os.path.dirname(os.path.abspath(__file__))
print(f'http://localhost:{port}')
Server(('127.0.0.1', port), partial(Handler, directory=root)).serve_forever()
