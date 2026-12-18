FROM node:24-alpine@sha256:deb5d6677935319519001805859a80efb24b45a7e9e291f574809f3b938eba6f

WORKDIR /app
COPY package.json ./
COPY src ./src
COPY scripts ./scripts

RUN addgroup -S mergeradar && adduser -S mergeradar -G mergeradar \
  && mkdir -p /app/data \
  && chown -R mergeradar:mergeradar /app

USER mergeradar
ENV NODE_ENV=production
ENV PORT=3000
ENV DATA_FILE=/app/data/mergeradar.json

EXPOSE 3000
CMD ["node", "src/server.js"]
