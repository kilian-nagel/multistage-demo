# One runnable stage: the backend alone.
FROM node:22-alpine
WORKDIR /app
COPY backend/ ./
ENV PORT=4000
EXPOSE 4000
USER node
CMD ["node", "server.js"]
