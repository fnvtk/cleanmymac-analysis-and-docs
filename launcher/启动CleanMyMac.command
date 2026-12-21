#!/bin/bash
set -u

BIN="/Applications/CleanMyMac-MAS.app/Contents/MacOS/CleanMyMac_5_MAS"

if pgrep -f "^${BIN}$" >/dev/null 2>&1; then
  pkill -TERM -f "^${BIN}$" 2>/dev/null || true
  sleep 1
  pkill -KILL -f "^${BIN}$" 2>/dev/null || true
  sleep 1
fi

exec /usr/bin/lldb -b \
  -o 'settings set target.disable-aslr true' \
  -o 'process launch --stop-at-entry' \
  -o 'memory write -s 4 0x1001b80bc 0x52800020' \
  -o 'memory write -s 4 0x1001b80c0 0xd65f03c0' \
  -o 'memory write -s 4 0x1001b2e8c 0x52800020' \
  -o 'memory write -s 4 0x1001b2e90 0xd65f03c0' \
  -o 'memory write -s 4 0x1001b352c 0xd28c2a00' \
  -o 'memory write -s 4 0x1001b3530 0xf2ac8d20' \
  -o 'memory write -s 4 0x1001b3534 0xd2fc8001' \
  -o 'memory write -s 4 0x1001b3538 0xd65f03c0' \
  -o 'process detach' \
  -o quit -- "$BIN"
