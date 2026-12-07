# @pack-draft/api

HTTP API on **Fastify 5**, **Zod 4**, **Drizzle ORM**, and **TypeScript** (ESM). Request and response validation uses [`fastify-type-provider-zod`](https://github.com/turkerdev/fastify-type-provider-zod).

Designed to match [ADR-003](../../docs/decisions/003-api-runtime-and-compute.md) (Node/TypeScript on ECS Fargate) and [ADR-012](../../docs/decisions/012-orm-and-migrations.md) (Drizzle + Drizzle Kit). Tests use **Vitest** per [ADR-009](../../docs/decisions/009-testing-framework.md).

## Prerequisites

Install monorepo tooling from the **repo root** first ([root README](../../README.md)): Node 22+, pnpm via Corepack, Docker, and Aikido Safe Chain. Then `pnpm install` at the root.

### macOS

- Docker Desktop for Mac running
- Terminal (zsh/bash) at the repo root for `pnpm` commands

### Windows

- Docker Desktop for Windows (WSL2 backend recommended)
- PowerShell or Windows Terminal at the repo root for `pnpm` commands

## Local Postgres

From the **repo root** (macOS / Linux / Windows):

```sh
pnpm db:up
```

That starts Postgres 17 via [docker-compose.yml](../../docker-compose.yml):

| Setting | Value |
| --- | --- |
| Host / port | `localhost:5432` |
| User / password | `pack` / `pack` |
| Database | `pack_draft` |
| URL | `postgresql://pack:pack@localhost:5432/pack_draft` |

Stop it with `pnpm db:down` (data persists in the `pack_draft_pg` volume unless you also remove the volume).

## Development

### macOS / Linux

```sh
cp apps/api/.env.example apps/api/.env   # optional — defaults match docker compose
pnpm db:up
pnpm db:migrate
pnpm dev:api
```

### Windows (PowerShell)

```powershell
Copy-Item apps\api\.env.example apps\api\.env   # optional
pnpm db:up
pnpm db:migrate
pnpm dev:api
```

Or from this directory: `pnpm dev`.

Dev server: [http://localhost:3000/health](http://localhost:3000/health) (port overridable via `PORT`).

## Environment

| Variable | Default | Description |
| --- | --- | --- |
| `NODE_ENV` | `development` | `development`, `test`, or `production` |
| `HOST` | `0.0.0.0` | Bind address |
| `PORT` | `3000` | Listen port |
| `LOG_LEVEL` | `info` | Fastify logger level |
| `DATABASE_URL` | local default below | Full Postgres URL. Wins over `DB_*` when set. |
| `DB_HOST` | — | Used with the other `DB_*` vars when `DATABASE_URL` is unset |
| `DB_PORT` | — | Database port |
| `DB_NAME` | — | Database name |
| `DB_USER` | — | Database user |
| `DB_PASSWORD` | — | Database password (URL-encoded when building the URL) |
| `DB_SECRET_ARN` | — | Migrate lambda only: Secrets Manager ARN when `DB_PASSWORD` is unset |
| `DB_SSL_CA_FILE` | — | Path to the RDS CA PEM. Required when `NODE_ENV=production` |

In `development` and `test`, a missing `DATABASE_URL` and missing `DB_*` set defaults to `postgresql://pack:pack@localhost:5432/pack_draft`. In `production`, set `DATABASE_URL` or all of `DB_HOST`, `DB_PORT`, `DB_NAME`, `DB_USER`, and `DB_PASSWORD`. ECS injects the `DB_*` vars (password from Secrets Manager). The migrate lambda injects `DB_SECRET_ARN` and fetches the password at runtime. Drizzle Kit always wants `DATABASE_URL` (use `.env`). See `src/env.ts`.

`GET /health` is a process liveness check (`status` + `uptime`) and does not query Postgres, so a paused Aurora does not fail the ALB check. The pool is created in `buildApp` and closed on Fastify `onClose` (SIGINT/SIGTERM).

Production pool settings (see `src/db/index.ts`): `max` 5, `connectionTimeoutMillis` 30s (Aurora resume), `idleTimeoutMillis` 10s (so Aurora can pause). TLS is on in production and uses the Amazon RDS CA at `certs/rds-global-bundle.pem`.

## Containers

Build both images from the **repo root**.

API (ECS):

```sh
docker build --platform linux/arm64 -f apps/api/Dockerfile -t pack-draft-api .
```

Migrate lambda:

```sh
docker buildx build --platform linux/arm64 --provenance=false \
  -f apps/api/lambdas/migrate/Dockerfile -t pack-draft-migrate .
```

The API image runs as uid `1000` and does not include `drizzle/` or `lambdas/`. The migrate image is based on `public.ecr.aws/lambda/nodejs:24` and includes the handler, shared helpers, and `drizzle/`.

## Lambdas

Each lambda lives under `lambdas/<name>/` with its own `Dockerfile`. The folder name is the lambda name (ECR `pack-draft-<env>-<name>`, function `pack-draft-<env>-<name>`). Shared helpers live in `lambdas/shared/` (no Dockerfile; CI matrices that look for `lambdas/*/Dockerfile` skip it).

### Shared secrets helper

`lambdas/shared/secrets.ts` reads Secrets Manager with a process-local TTL cache (default 5 minutes). It caches the in-flight promise so concurrent cold starts share one request. Failed reads are not cached. There is no forced refresh after rotation inside the TTL; that is enough for short-lived functions like migrate.

### Adding a lambda

1. Add `lambdas/<name>/handler.ts` and `Dockerfile`.
2. Add an entry to `local.lambdas` in `infrastructure/environments/<env>/lambdas.tf`.
3. CI applies twice: once with tags for functions already in state, then push images, then apply with tags for every `lambdas/*/Dockerfile` so Terraform can create new functions.

## Database schema and migrations

Schema lives under `src/db/schema/`. Shared audit fields (`created_at`, `updated_at`, `created_by`, `updated_by`) are defined once in `metadata.ts` and spread into tables. `created_at` / initial `updated_at` default on insert; on row updates, set `updated_at` and `updated_by` in code (no ORM or trigger auto-update).

Workflow (same commands on macOS and Windows):

1. Edit TypeScript schema files.
2. Generate SQL with a descriptive name:

   ```sh
   pnpm db:generate -- --name=create_users
   ```

   From the repo root: `pnpm db:generate -- --name=create_users`.
3. Review and commit the new files under `drizzle/`.
4. Apply locally: `pnpm db:migrate` (Drizzle Kit).

In AWS, the migrate lambda applies the same SQL under `drizzle/` (no `drizzle-kit` in the image). Locally you can also run the production runner after `pnpm build`: `pnpm db:migrate:prod`.

| Script | Purpose |
| --- | --- |
| `db:generate -- --name=<slug>` | Diff schema → named SQL migration in `drizzle/` |
| `db:migrate` | Apply pending migrations with Drizzle Kit |
| `db:migrate:prod` | Apply pending migrations with `node dist/migrate.js` |
| `db:studio` | Open Drizzle Studio against the local DB |

Do not use `drizzle-kit push` for shared or deployed databases; keep migrations as the source of applied schema.

## Scripts

Run from `apps/api` or with `pnpm --filter @pack-draft/api <script>` from the root.

| Script | Purpose |
| --- | --- |
| `dev` | `tsx watch src/server.ts` |
| `build` | Emit JS to `dist/` |
| `start` | `node dist/server.js` (run `build` first) |
| `typecheck` | `tsc --noEmit` |
| `test` | Vitest (`fastify.inject()` in tests — no network bind) |
| `db:generate` | Generate Drizzle migrations (pass `-- --name=<slug>`) |
| `db:migrate` | Apply Drizzle migrations (Kit) |
| `db:migrate:prod` | Apply migrations without Kit |
| `db:studio` | Drizzle Studio |

## Project layout

```
src/
  server.ts       Entry: load env, listen, graceful shutdown
  app.ts          Fastify instance, Zod compiler, route registration
  env.ts          Zod-validated environment
  migrate.ts      CLI entry for db:migrate:prod
  db/
    index.ts      Drizzle client + pg Pool factory
    migrate.ts    Shared migrate runner
    schema/       Table definitions (source of truth for migrations)
  routes/         Route plugins (one file per area)
lambdas/
  shared/         Helpers shared by every lambda
  migrate/        Migrate lambda handler + Dockerfile
  tsconfig.build.json
certs/            RDS CA bundle for production TLS
drizzle/          Generated SQL migrations (commit these)
drizzle.config.ts Drizzle Kit config
```

Add routes by registering a `FastifyPluginAsyncZod` in `app.ts`, with `schema.response` / body / query defined in Zod.

## Production build

**macOS / Linux**

```sh
pnpm build
PORT=3000 pnpm start
```

**Windows (PowerShell)**

```powershell
pnpm build
$env:PORT = "3000"
pnpm start
```

## Related docs

- [Root README](../../README.md) — monorepo commands, Safe Chain, Mac/Windows setup
- [ADR-001](../../docs/decisions/001-primary-database.md) — PostgreSQL
- [ADR-003](../../docs/decisions/003-api-runtime-and-compute.md) — runtime and hosting
- [ADR-012](../../docs/decisions/012-orm-and-migrations.md) — Drizzle ORM and migrations
