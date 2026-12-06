import { drizzle } from "drizzle-orm/node-postgres";
import { readFileSync } from "node:fs";
import { Pool, type PoolConfig } from "pg";
import type { Env } from "../env.js";
import * as schema from "./schema/index.js";

export type DbPoolEnv = Pick<Env, "DATABASE_URL" | "NODE_ENV">;

export function poolConfig(env: DbPoolEnv): PoolConfig {
  const config: PoolConfig = {
    connectionString: env.DATABASE_URL,
    max: 5,
    connectionTimeoutMillis: 30_000,
    idleTimeoutMillis: 10_000,
  };

  if (env.NODE_ENV !== "production") {
    return config;
  }

  const caFile = process.env.DB_SSL_CA_FILE;
  if (!caFile) {
    throw new Error("DB_SSL_CA_FILE is required when NODE_ENV is production");
  }

  return {
    ...config,
    ssl: {
      rejectUnauthorized: true,
      ca: readFileSync(caFile, "utf8"),
    },
  };
}

export function createDb(env: DbPoolEnv) {
  const pool = new Pool(poolConfig(env));
  const db = drizzle({ client: pool, schema });
  return { db, pool };
}

export type Db = ReturnType<typeof createDb>["db"];
