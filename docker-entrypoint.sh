#!/bin/sh
set -eu

if [ ! -x /work/node_modules/.bin/playwright ]; then
  mkdir -p /work/node_modules
  cp -a /app/node_modules/. /work/node_modules/
fi

exec "$@"

