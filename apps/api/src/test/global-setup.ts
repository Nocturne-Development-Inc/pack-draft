import { Pool } from "pg";
import { runMigrations } from "../db/migrate.js";
import { getAdminDatabaseUrl, getTestDatabaseUrl, MIGRATIONS_FOLDER, TEST_DB_NAME } from "./db.js";

async function recreateDatabase(adminUrl: string, dbName: string): Promise<void> {
  const pool = new Pool({ connectionString: adminUrl });
  try {
    await pool.query(`DROP DATABASE IF EXISTS "${dbName}" WITH (FORCE)`);
    await pool.query(`CREATE DATABASE "${dbName}"`);
  } finally {
    await pool.end();
  }
}

async function dropDatabase(adminUrl: string, dbName: string): Promise<void> {
  const pool = new Pool({ connectionString: adminUrl });
  try {
    await pool.query(`DROP DATABASE IF EXISTS "${dbName}" WITH (FORCE)`);
  } finally {
    await pool.end();
  }
}

export async function setup(): Promise<void> {
  const adminUrl = getAdminDatabaseUrl();
  await recreateDatabase(adminUrl, TEST_DB_NAME);
  await runMigrations({ DATABASE_URL: getTestDatabaseUrl(), NODE_ENV: "test" }, MIGRATIONS_FOLDER);
}

export async function teardown(): Promise<void> {
  await dropDatabase(getAdminDatabaseUrl(), TEST_DB_NAME);
}
