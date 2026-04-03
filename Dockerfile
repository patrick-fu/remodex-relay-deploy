FROM node:22-alpine

WORKDIR /app

COPY relay/package*.json ./relay/
RUN cd relay && npm ci --omit=dev

COPY relay ./relay

ENV NODE_ENV=production
EXPOSE 9000

CMD ["node", "/app/relay/server.js"]
