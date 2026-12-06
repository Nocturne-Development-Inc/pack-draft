import { drizzle } from "drizzle-orm/node-postgres";
import { migrate } from "drizzle-orm/node-postgres/migrator";
import { Pool } from "pg";
import type { Env } from "../env.js";
import { poolConfig } from "./index.js";

export async function runMigrations(
  env: Pick<Env, "DATABASE_URL" | "NODE_ENV">,
  migrationsFolder: string,
) {
  const pool = new Pool(poolConfig(env));
  try {
    const db = drizzle(pool);
    await migrate(db, { migrationsFolder });
  } finally {
    await pool.end();
  }
}
