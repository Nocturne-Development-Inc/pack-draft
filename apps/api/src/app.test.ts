import type { Pool } from "pg";
import { afterAll, beforeAll, describe, expect, it } from "vitest";
import { buildApp, type App } from "./app.js";
import type { Db } from "./db/index.js";
import { DEFAULT_DATABASE_URL, loadEnv } from "./env.js";

function stubPool(): Pool {
  return {
    query: async () => ({ rows: [{ "?column?": 1 }] }),
    end: async () => undefined,
  } as unknown as Pool;
}

function stubDb(rows: unknown[] = []): Db {
  return {
    select: () => ({
      from: async () => rows,
    }),
  } as unknown as Db;
}

describe("GET /health", () => {
  let app: App;

  beforeAll(async () => {
    app = await buildApp(
      { LOG_LEVEL: "silent", DATABASE_URL: DEFAULT_DATABASE_URL, NODE_ENV: "test" },
      { db: stubDb(), pool: stubPool() },
    );
  });
  afterAll(async () => {
    await app.close();
  });

  it("returns ok", async () => {
    const res = await app.inject({ method: "GET", url: "/health" });
    expect(res.statusCode).toBe(200);
    expect(res.json()).toMatchObject({ status: "ok" });
  });
});

describe("GET /users", () => {
  let app: App;

  beforeAll(async () => {
    app = await buildApp(
      { LOG_LEVEL: "silent", DATABASE_URL: DEFAULT_DATABASE_URL, NODE_ENV: "test" },
      { db: stubDb(), pool: stubPool() },
    );
  });
  afterAll(async () => {
    await app.close();
  });

  it("returns an empty list", async () => {
    const res = await app.inject({ method: "GET", url: "/users" });
    expect(res.statusCode).toBe(200);
    expect(res.json()).toEqual([]);
  });
});

describe("loadEnv", () => {
  it("applies defaults outside production", () => {
    expect(loadEnv({})).toMatchObject({
      PORT: 3000,
      NODE_ENV: "development",
      DATABASE_URL: DEFAULT_DATABASE_URL,
    });
  });

  it("rejects an invalid port", () => {
    expect(() => loadEnv({ PORT: "nope" })).toThrow(/Invalid environment/);
  });

  it("requires DATABASE_URL or DB_* in production", () => {
    expect(() => loadEnv({ NODE_ENV: "production" })).toThrow(
      /DATABASE_URL is required when NODE_ENV is production/,
    );
  });

  it("accepts an explicit DATABASE_URL in production", () => {
    expect(
      loadEnv({
        NODE_ENV: "production",
        DATABASE_URL: "postgresql://prod:prod@db:5432/pack",
      }),
    ).toMatchObject({
      NODE_ENV: "production",
      DATABASE_URL: "postgresql://prod:prod@db:5432/pack",
    });
  });

  it("builds DATABASE_URL from DB_* parts", () => {
    expect(
      loadEnv({
        NODE_ENV: "production",
        DB_HOST: "db.example",
        DB_PORT: "5432",
        DB_NAME: "pack_draft",
        DB_USER: "pack_draft",
        DB_PASSWORD: "secret",
      }),
    ).toMatchObject({
      DATABASE_URL: "postgresql://pack_draft:secret@db.example:5432/pack_draft",
    });
  });

  it("URL-encodes special characters in the DB password", () => {
    expect(
      loadEnv({
        NODE_ENV: "production",
        DB_HOST: "db.example",
        DB_PORT: "5432",
        DB_NAME: "pack_draft",
        DB_USER: "pack_draft",
        DB_PASSWORD: "p@ss/w:rd?",
      }),
    ).toMatchObject({
      DATABASE_URL: "postgresql://pack_draft:p%40ss%2Fw%3Ard%3F@db.example:5432/pack_draft",
    });
  });

  it("prefers DATABASE_URL over DB_* parts", () => {
    expect(
      loadEnv({
        NODE_ENV: "production",
        DATABASE_URL: "postgresql://explicit:explicit@db:5432/pack",
        DB_HOST: "ignored",
        DB_PORT: "5432",
        DB_NAME: "ignored",
        DB_USER: "ignored",
        DB_PASSWORD: "ignored",
      }),
    ).toMatchObject({
      DATABASE_URL: "postgresql://explicit:explicit@db:5432/pack",
    });
  });
});
