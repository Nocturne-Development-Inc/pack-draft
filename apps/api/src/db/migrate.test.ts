import { Pool } from "pg";
import { afterAll, beforeAll, describe, expect, it } from "vitest";
import { databaseUrlFor, getAdminDatabaseUrl, MIGRATIONS_FOLDER } from "../test/db.js";
import { runMigrations } from "./migrate.js";

const MIGRATE_TEST_DB = "pack_draft_migrate_test";

async function querySchemaSnapshot(pool: Pool) {
  const [tables, columns, indexes, migrations] = await Promise.all([
    pool.query<{ table_name: string }>(
      `SELECT table_name
       FROM information_schema.tables
       WHERE table_schema = 'public'
       ORDER BY table_name`,
    ),
    pool.query<{ table_name: string; column_name: string; data_type: string; is_nullable: string }>(
      `SELECT table_name, column_name, data_type, is_nullable
       FROM information_schema.columns
       WHERE table_schema = 'public'
       ORDER BY table_name, ordinal_position`,
    ),
    pool.query<{ indexname: string; indexdef: string }>(
      `SELECT indexname, indexdef
       FROM pg_indexes
       WHERE schemaname = 'public'
       ORDER BY indexname`,
    ),
    pool.query<{ id: number; hash: string }>(
      `SELECT id, hash
       FROM drizzle.__drizzle_migrations
       ORDER BY id`,
    ),
  ]);

  return {
    tables: tables.rows,
    columns: columns.rows,
    indexes: indexes.rows,
    migrations: migrations.rows,
  };
}

describe("database migrations", () => {
  const adminUrl = getAdminDatabaseUrl();
  const targetUrl = databaseUrlFor(MIGRATE_TEST_DB);

  beforeAll(async () => {
    const adminPool = new Pool({ connectionString: adminUrl });
    try {
      await adminPool.query(`DROP DATABASE IF EXISTS "${MIGRATE_TEST_DB}" WITH (FORCE)`);
      await adminPool.query(`CREATE DATABASE "${MIGRATE_TEST_DB}"`);
    } finally {
      await adminPool.end();
    }
  });

  afterAll(async () => {
    const adminPool = new Pool({ connectionString: adminUrl });
    try {
      await adminPool.query(`DROP DATABASE IF EXISTS "${MIGRATE_TEST_DB}" WITH (FORCE)`);
    } finally {
      await adminPool.end();
    }
  });

  it("applies all migrations to an empty database and is idempotent on re-run", async () => {
    await runMigrations({ DATABASE_URL: targetUrl, NODE_ENV: "test" }, MIGRATIONS_FOLDER);

    const pool = new Pool({ connectionString: targetUrl });
    try {
      const firstSnapshot = await querySchemaSnapshot(pool);

      expect(firstSnapshot.tables.map((t) => t.table_name)).toEqual([
        "auth_identities",
        "profiles",
        "role_changes",
        "users",
      ]);
      expect(firstSnapshot.migrations).toHaveLength(2);

      await runMigrations({ DATABASE_URL: targetUrl, NODE_ENV: "test" }, MIGRATIONS_FOLDER);

      const secondSnapshot = await querySchemaSnapshot(pool);
      expect(secondSnapshot).toEqual(firstSnapshot);
    } finally {
      await pool.end();
    }
  });
});
