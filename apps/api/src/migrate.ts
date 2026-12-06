import "dotenv/config";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";
import { runMigrations } from "./db/migrate.js";
import { loadEnv } from "./env.js";

const env = loadEnv();
const migrationsFolder = join(dirname(fileURLToPath(import.meta.url)), "../drizzle");

try {
  await runMigrations(env, migrationsFolder);
} catch (err) {
  console.error(err);
  process.exit(1);
}
