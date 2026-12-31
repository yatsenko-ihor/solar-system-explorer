#!/bin/sh
# Двічі клікни, щоб запустити сцену.
cd "$(dirname "$0")" || exit 1
( sleep 1; open http://localhost:8000 ) &
python3 serve.py 8000
