#!/bin/sh
set -e
export NGINX_PORT="${PORT:-8080}"
mkdir -p "${DATA_DIR:-/data}"
PORT=${NGINX_PORT} envsubst '${PORT}' < /etc/nginx/nginx.conf.template > /etc/nginx/nginx.conf
(cd /srv/api && PORT=3000 node server.js) &
API=$!
nginx -g 'daemon off;' &
NGX=$!
trap 'kill $API $NGX 2>/dev/null' TERM INT
wait -n $API $NGX
kill $API $NGX 2>/dev/null
exit 1
