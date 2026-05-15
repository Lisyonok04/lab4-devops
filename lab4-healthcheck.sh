#!/usr/bin/env bash
set -euo pipefail

URL="http://127.0.0.1:8000/"
if curl -s -o /dev/null -w "%{http_code}" "$URL" | grep -q "200"; then
    echo "OK: сервис доступен"
    exit 0
else
    echo "FAIL: сервис не отвечает"
    exit 1
fi
