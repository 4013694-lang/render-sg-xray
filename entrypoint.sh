#!/bin/sh
# Render Web Service entrypoint: builds xray config from env vars and runs it.
# Render terminates TLS at the edge; xray serves plain VLESS+WebSocket on $PORT.
set -e
: "${UUID:?UUID env var is required}"
: "${WS_PATH:=/vless}"
PORT="${PORT:-10000}"

mkdir -p /etc/xray
cat > /etc/xray/config.json <<EOF
{
  "log": {"loglevel": "warning"},
  "inbounds": [
    {
      "port": ${PORT},
      "listen": "0.0.0.0",
      "protocol": "vless",
      "settings": {
        "clients": [{"id": "${UUID}"}],
        "decryption": "none"
      },
      "streamSettings": {
        "network": "ws",
        "wsSettings": {"path": "${WS_PATH}"}
      }
    }
  ],
  "outbounds": [{"protocol": "freedom", "tag": "direct"}]
}
EOF
exec /usr/local/bin/xray run -c /etc/xray/config.json
