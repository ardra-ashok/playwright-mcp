FROM mcr.microsoft.com/playwright:v1.66.1-noble

WORKDIR /app

COPY package.json package-lock.json ./
RUN npm ci

ENV NODE_PATH=/app/node_modules

COPY docker-entrypoint.sh /usr/local/bin/docker-entrypoint
RUN chmod +x /usr/local/bin/docker-entrypoint

WORKDIR /work

ENTRYPOINT ["docker-entrypoint"]

