#!/bin/sh
set -e

CONFIG_PATH=/data/options.json
FRPC_CONF=/tmp/frpc.toml

SERVER_ADDR=$(jq -r ".server_addr" "$CONFIG_PATH")
SERVER_PORT=$(jq -r ".server_port" "$CONFIG_PATH")
AUTH_TOKEN=$(jq -r ".auth_token" "$CONFIG_PATH")

cat > "$FRPC_CONF" << EOF
serverAddr = "$SERVER_ADDR"
serverPort = $SERVER_PORT
auth.method = "token"
auth.token = "$AUTH_TOKEN"
EOF

PROXY_COUNT=$(jq ".proxies | length" "$CONFIG_PATH")
i=0
while [ "$i" -lt "$PROXY_COUNT" ]; do
  NAME=$(jq -r ".proxies[$i].name" "$CONFIG_PATH")
  TYPE=$(jq -r ".proxies[$i].type" "$CONFIG_PATH")
  LOCAL_IP=$(jq -r ".proxies[$i].local_ip" "$CONFIG_PATH")
  LOCAL_PORT=$(jq -r ".proxies[$i].local_port" "$CONFIG_PATH")
  REMOTE_PORT=$(jq -r ".proxies[$i].remote_port" "$CONFIG_PATH")
  
  cat >> "$FRPC_CONF" << EOF

[[proxies]]
name = "$NAME"
type = "$TYPE"
localIP = "$LOCAL_IP"
localPort = $LOCAL_PORT
remotePort = $REMOTE_PORT
EOF
  i=$((i + 1))
done

echo "=== FRP 配置 ==="
cat "$FRPC_CONF"
echo "================="
echo "启动 frpc..."

exec frpc -c "$FRPC_CONF"
