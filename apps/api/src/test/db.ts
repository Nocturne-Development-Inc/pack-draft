import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";
import type { Pool } from "pg";
import { createDb } from "../db/index.js";
import { DEFAULT_DATABASE_URL } from "../env.js";

export const TEST_DB_NAME = "pack_draft_test";

export const MIGRATIONS_FOLDER = join(dirname(fileURLToPath(import.meta.url)), "../../drizzle");

export function getAdminDatabaseUrl(): string {
  return process.env.DATABASE_URL ?? DEFAULT_DATABASE_URL;
}

export function databaseUrlFor(dbName: string): string {
  const url = new URL(getAdminDatabaseUrl());
  url.pathname = `/${dbName}`;
  return url.toString();
}

export function getTestDatabaseUrl(): string {
  return process.env.TEST_DATABASE_URL ?? databaseUrlFor(TEST_DB_NAME);
}

export function createTestDb() {
  return createDb({
    DATABASE_URL: getTestDatabaseUrl(),
    NODE_ENV: "test",
  });
}

export async function truncateAllTables(pool: Pool): Promise<void> {
  await pool.query(
    `TRUNCATE TABLE "role_changes", "profiles", "auth_identities", "users" RESTART IDENTITY CASCADE`,
  );
}
