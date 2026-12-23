# Multi-stage demo

One `Dockerfile`, two runnable stages:

- `frontend` serves a page on `$PORT` (8080 by default).
- `backend` answers `GET /api/hello` on `$PORT` (4000 by default).

Serve `frontend` on `/` and `backend` on `/api` of the same host: the page
shows "Hello from the backend stage" when both are up.
