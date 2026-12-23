const http = require("node:http");

const port = Number(process.env.PORT) || 4000;
const startedAt = new Date().toISOString();

http
  .createServer((req, res) => {
    const json = (status, body) => {
      res.writeHead(status, { "content-type": "application/json" });
      res.end(JSON.stringify(body));
    };
    if (req.url === "/api/hello") {
      return json(200, { message: "Hello from the backend stage (v2)", startedAt });
    }
    if (req.url === "/api/health" || req.url === "/") {
      return json(200, { status: "ok" });
    }
    json(404, { error: "not found", path: req.url });
  })
  .listen(port, "0.0.0.0", () => console.log(`backend listening on ${port}`));
