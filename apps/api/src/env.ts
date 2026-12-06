import { z } from "zod";

export const DEFAULT_DATABASE_URL = "postgresql://pack:pack@localhost:5432/pack_draft";

const envSchema = z.object({
  NODE_ENV: z.enum(["development", "test", "production"]).default("development"),
  HOST: z.string().default("0.0.0.0"),
  PORT: z.coerce.number().int().min(0).max(65535).default(3000),
  LOG_LEVEL: z.enum(["fatal", "error", "warn", "info", "debug", "trace", "silent"]).default("info"),
  DATABASE_URL: z.string().min(1).optional(),
  DB_HOST: z.string().min(1).optional(),
  DB_PORT: z.coerce.number().int().min(1).max(65535).optional(),
  DB_NAME: z.string().min(1).optional(),
  DB_USER: z.string().min(1).optional(),
  DB_PASSWORD: z.string().min(1).optional(),
});

export type Env = z.infer<typeof envSchema> & { DATABASE_URL: string };

function databaseUrlFromParts(parts: {
  DB_HOST: string;
  DB_PORT: number;
  DB_NAME: string;
  DB_USER: string;
  DB_PASSWORD: string;
}): string {
  const user = encodeURIComponent(parts.DB_USER);
  const password = encodeURIComponent(parts.DB_PASSWORD);
  return `postgresql://${user}:${password}@${parts.DB_HOST}:${parts.DB_PORT}/${parts.DB_NAME}`;
}

export function loadEnv(source: NodeJS.ProcessEnv = process.env): Env {
  const result = envSchema.safeParse(source);
  if (!result.success) {
    throw new Error(`Invalid environment:\n${z.prettifyError(result.error)}`);
  }

  const { NODE_ENV, DATABASE_URL, DB_HOST, DB_PORT, DB_NAME, DB_USER, DB_PASSWORD, ...rest } =
    result.data;

  if (DATABASE_URL) {
    return { NODE_ENV, DATABASE_URL, DB_HOST, DB_PORT, DB_NAME, DB_USER, DB_PASSWORD, ...rest };
  }

  if (DB_HOST && DB_PORT && DB_NAME && DB_USER && DB_PASSWORD) {
    return {
      NODE_ENV,
      DATABASE_URL: databaseUrlFromParts({ DB_HOST, DB_PORT, DB_NAME, DB_USER, DB_PASSWORD }),
      DB_HOST,
      DB_PORT,
      DB_NAME,
      DB_USER,
      DB_PASSWORD,
      ...rest,
    };
  }

  if (NODE_ENV !== "production") {
    return {
      NODE_ENV,
      DATABASE_URL: DEFAULT_DATABASE_URL,
      DB_HOST,
      DB_PORT,
      DB_NAME,
      DB_USER,
      DB_PASSWORD,
      ...rest,
    };
  }

  throw new Error(
    "Invalid environment:\nDATABASE_URL is required when NODE_ENV is production, or set DB_HOST, DB_PORT, DB_NAME, DB_USER, and DB_PASSWORD",
  );
}
