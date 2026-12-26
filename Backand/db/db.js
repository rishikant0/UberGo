import mongoose from "mongoose";

const INITIAL_RETRY_DELAY_MS = 1_000;
const MAX_RETRY_DELAY_MS = 30_000;

const wait = (milliseconds) =>
  new Promise((resolve) => setTimeout(resolve, milliseconds));

const connectDB = async () => {
  let attempt = 0;

  while (mongoose.connection.readyState !== 1) {
    attempt += 1;

    try {
      await mongoose.connect(process.env.DB_CONNECT);
      console.log("MongoDB connected successfully");
      return;
    } catch {
      const delay = Math.min(
        INITIAL_RETRY_DELAY_MS * 2 ** (attempt - 1),
        MAX_RETRY_DELAY_MS
      );
      console.error(
        `MongoDB connection attempt ${attempt} failed; retrying in ${delay}ms`
      );
      await wait(delay);
    }
  }
};

export default connectDB;
