if (!process.env.DATABASE_URL) {
  process.env.DATABASE_URL = "file:C:/Users/john/Documents/BeQuest SA Docs/Tafara personal/AntiGravity/3chiil_app/dev.db";
}
console.log("DATABASE_URL set to:", process.env.DATABASE_URL);
