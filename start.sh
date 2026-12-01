#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
PORT="${PORT:-8080}"
IP=$(ipconfig getifaddr en0 2>/dev/null || ipconfig getifaddr en1 2>/dev/null || echo "")
echo "小财罐已启动"
echo "  本机：http://127.0.0.1:${PORT}"
[ -n "$IP" ] && echo "  同一 WiFi 的手机：http://${IP}:${PORT}"
echo "（关闭此窗口即停止）"
(sleep 1; open "http://127.0.0.1:${PORT}" 2>/dev/null) &
exec python3 -m http.server "$PORT" --bind 0.0.0.0
