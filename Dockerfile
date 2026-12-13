FROM node:22-alpine

RUN apk add --no-cache ca-certificates

WORKDIR /app

COPY package.json server.js ./
COPY scripts ./scripts

RUN node scripts/download-xray.js

ENV NODE_ENV=production PORT=3000 HOSTNAME=0.0.0.0
EXPOSE 3000

USER node
CMD ["node", "server.js"]
