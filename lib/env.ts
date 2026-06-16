if (!process.env.DATABASE_URL) {
  process.env.DATABASE_URL = "file:./dev.db";
}
console.log("DATABASE_URL set to:", process.env.DATABASE_URL);
