import cors from "cors";
import express from "express";
import helmet from "helmet";
import morgan from "morgan";

export function createApp() {
  const app = express();
  const allowedOrigin = process.env.FRONTEND_ORIGIN ?? "http://localhost:5173";

  app.use(helmet());
  app.use(cors({ origin: allowedOrigin }));
  app.use(express.json({ limit: "1mb" }));
  app.use(morgan("combined"));

  app.get("/api/health", (_request, response) => {
    response.status(200).json({
      status: "ok",
      service: "backend",
      timestamp: new Date().toISOString(),
    });
  });

  app.use((_request, response) => {
    response.status(404).json({ error: "Not found" });
  });

  app.use((error, _request, response, _next) => {
    console.error("Unhandled request error:", error);
    response.status(500).json({ error: "Internal server error" });
  });

  return app;
}
