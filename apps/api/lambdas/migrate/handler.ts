import { fileURLToPath } from "node:url";
import { runMigrations } from "../../src/db/migrate.js";
import { loadEnv } from "../../src/env.js";
import { secrets } from "../shared/secrets.js";

type AuroraSecret = {
  password: string;
};

export async function handler() {
  let password = process.env.DB_PASSWORD;
  if (!password) {
    const secretArn = process.env.DB_SECRET_ARN;
    if (!secretArn) {
      throw new Error("DB_PASSWORD or DB_SECRET_ARN is required");
    }
    const secret = await secrets.getJson<AuroraSecret>(secretArn);
    if (!secret.password) {
      throw new Error(`Secret ${secretArn} is missing password`);
    }
    password = secret.password;
  }

  const env = loadEnv({ ...process.env, DB_PASSWORD: password });
  const migrationsFolder = fileURLToPath(new URL("../../drizzle", import.meta.url));
  await runMigrations(env, migrationsFolder);
  return { ok: true as const };
}
