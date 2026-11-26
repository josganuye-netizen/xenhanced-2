#!/bin/sh
while true; do
  xray run -c /app/config.json
  sleep 1
done &

python3 /app/app.py &
sleep 1

exec python3 /app/proxy_wrapper.py
