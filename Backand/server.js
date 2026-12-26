import dotenv from "dotenv";
dotenv.config();   // ✅ MUST BE FIRST LINE

import express from "express";
import cors from "cors";
import http from "http";
import mongoose from "mongoose";

import connectDB from "./db/db.js";
import userRoutes from "./routes/user.routes.js";
import captainRoutes from "./routes/captain.routes.js";
import rideRoutes from "./routes/ride.route.js";
import mapsRoutes from "./routes/maps.routes.js";

import { initializeSocket } from "./socket.js";

const app = express();
const server = http.createServer(app);

const defaultCorsOrigins = [
  "http://localhost:5173",
  "http://127.0.0.1:5173",
];
const corsOrigins = new Set(
  (process.env.CORS_ORIGINS || defaultCorsOrigins.join(","))
    .split(",")
    .map((origin) => origin.trim())
    .filter(Boolean)
);

export const isAllowedOrigin = (origin) => !origin || corsOrigins.has(origin);

// Middleware
app.use(
  cors({
    origin(origin, callback) {
      callback(null, isAllowedOrigin(origin));
    },
  })
);
app.use(express.json());
app.use(express.urlencoded({ extended: true }));

// Initialize socket
initializeSocket(server, isAllowedOrigin);

const PORT = process.env.PORT || 4000;

// Test route
app.get("/", (req, res) => {
  res.send("Server is running 🚀");
});

app.get("/health/ready", (req, res) => {
  const isReady = mongoose.connection.readyState === 1;
  res.status(isReady ? 200 : 503).json({ status: isReady ? "ready" : "not_ready" });
});

// Routes
app.use("/users", userRoutes);
app.use("/captains", captainRoutes);
app.use("/maps", mapsRoutes);
app.use("/rides", rideRoutes);

// Start HTTP immediately so readiness can report 503 while MongoDB reconnects.
server.listen(PORT, () => {
  console.log(`Server running on port ${PORT}`);
  void connectDB();
});

export default app;
