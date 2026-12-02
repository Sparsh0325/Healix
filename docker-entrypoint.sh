#!/bin/sh
set -eu

PORT="${PORT:-10000}"
sed -i "0,/port=\"8080\"/s//port=\"${PORT}\"/" "$CATALINA_HOME/conf/server.xml"

exec "$CATALINA_HOME/bin/catalina.sh" run
