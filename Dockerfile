FROM node:25-alpine@sha256:bdf2cca6fe3dabd014ea60163eca3f0f7015fbd5c7ee1b0e9ccb4ced6eb02ef4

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
