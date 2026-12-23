# Two runnable images from one Dockerfile:
#   docker build --target backend  -t demo-backend  .
#   docker build --target frontend -t demo-frontend .
# The frontend calls the backend on the same host under /api.

FROM node:22-alpine AS base
WORKDIR /app
ENV NODE_ENV=production

FROM base AS backend
COPY backend/ ./
ENV PORT=4000
EXPOSE 4000
USER node
CMD ["node", "server.js"]

FROM base AS frontend
COPY frontend/ ./
ENV PORT=8080
EXPOSE 8080
USER node
CMD ["node", "server.js"]
