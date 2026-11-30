# Milestone 2: Accounts, sign-in, and staging environment

**Statement of Work: requirements** (full specification)

| | |
| --- | --- |
| Status | Draft for client review |
| Date | 2026-11-29 |
| Source | [Milestones 2.txt](./Milestones%202.txt), [project scope](../project_scope.md), and the ADRs in [docs/decisions](../../docs/decisions/) |
| Builds on | [Milestone 1: project setup](../1_project_setup/requirements.md) |

**Related docs**

- Client / Word paste: [deliverables-sow.txt](./deliverables-sow.txt) — condensed deliverables, acceptance criteria, business logic
- Execution checklist: [tracking.md](./tracking.md) — infra, backend, frontend, accounts, spikes, sign-off

---

## 1. Purpose

After this milestone, a person can install the staging app on an iPhone or an Android phone, create an account, set up a profile, and change settings. Admins can give other accounts the admin role. All of it runs on a staging environment in AWS that we build from code.

Nothing is deployed today. This milestone has two parts:

1. **Build the staging environment.** AWS account, network, database, API hosting, a deploy pipeline that signs in to AWS with OIDC, a migration Lambda, and the Auth0 tenant.
2. **Build accounts and profiles on top of it.** The API, the database tables, and the app screens.

Production is not part of this milestone. We build staging so that production later reuses the same Terraform modules with different settings.

## 2. How to read this document

- **Must** means the milestone is not done without it. **Should** means we plan to do it, and a miss does not block acceptance.
- **Decision needed** marks an item where we picked a default but the client must confirm. Section 13 lists all of them.
- IDs (for example `BE-API-3`) are stable, so the acceptance list and later change requests can point at them.
- Technology choices come from the ADRs. Almost all are still **Proposed (pending client approval)**. ADR-012 (Drizzle) is Accepted. This document assumes the Proposed ADRs are approved. Section 5 lists where this milestone departs from them on purpose.

## 3. Scope at a glance

| Area | What we deliver |
| --- | --- |
| Staging environment | AWS account, Terraform, network, RDS for PostgreSQL, ECS Fargate API, load balancer, container registry, secrets, migration Lambda |
| Delivery pipeline | CircleCI builds, tests, and deploys to staging. CircleCI signs in to AWS with OIDC. Migrations run last. |
| Sign-in | Auth0 staging tenant with email and password, Apple, and Google. Email verification and password reset emails. Persistent sessions. |
| Account and profile API | Account, profile, username rules, generated avatar, profile visibility, public profile |
| Roles | `standard` and `admin` roles, stored in our database, assignable by admins |
| Mobile app | Sign-in, first-time profile setup, My Profile, Edit Profile, Settings, placeholder tabs, logout. Distributed as Expo builds. |
| Logging | API logs and errors sent to PostHog |

---

## 4. Assumptions and client dependencies

The client provides or confirms these. Delays here move the dates.

| # | Item | Needed for | Notes |
| --- | --- | --- | --- |
| D1 | **Apple Developer Program account** (organization) | Sign in with Apple, and installing iOS builds on testers' phones | An organization account needs a D-U-N-S number and can take weeks ([ADR-008](../../docs/decisions/008-mobile-app-deployments.md)). If it is late, we ship email and Google first and add Apple when the account is ready. |
| D2 | **Google Cloud project** for OAuth client IDs | Google sign-in | The project holds only OAuth credentials. No Google Play account is needed, because we are not publishing to the stores. |
| D3 | **App name and reverse-DNS bundle ID prefix** | Auth0 app settings and the sign-in callback | Staging uses its own bundle ID ([ADR-008](../../docs/decisions/008-mobile-app-deployments.md)). |
| D4 | **Client-owned accounts** for AWS, Auth0, Expo, and PostHog | Everything | See section 5. Engineers get roles, never the owner login. Two-factor sign-in on every account. |
| D5 | **A list of admin email addresses** | First admins (BE-RULE-5) | Used once to create the first admins. Admins then assign roles through the API. |

Also assumed:

- Milestone 1 is complete: the monorepo exists on GitHub, branch protection is on, and `apps/api`, `apps/mobile`, and `infrastructure/` run locally.
- The existing `users` table in `apps/api` (a `name` and `email` placeholder) holds no real data and can be replaced.

---

## 5. Accounts and departures from the ADRs

### Accounts

| Account | What it holds | Plan at this milestone | Source |
| --- | --- | --- | --- |
| **AWS** | An AWS Organization with a management account and a **staging account**. IAM Identity Center for people. No long-lived access keys. | Pay as you go | [ADR-002](../../docs/decisions/002-cloud-provider.md) |
| **Auth0** | A **staging tenant**. Production gets its own tenant later. | Free. Moves to Essentials only if the client wants guided account linking (BE-AUTH-10). | [ADR-004](../../docs/decisions/004-auth-service.md) |
| **Expo** | The Expo organization that owns the app, EAS builds, and environment variables | Starter ($19 per month plus usage) | [ADR-008](../../docs/decisions/008-mobile-app-deployments.md) |
| **PostHog** | One project for staging logs and errors | Free tier | [ADR-015](../../docs/decisions/015-logging-and-alerting.md) |
| **CircleCI** | Pipelines for the repo | Plan to be confirmed | [ADR-003](../../docs/decisions/003-api-runtime-and-compute.md) |

### Where this milestone departs from the ADRs

| ADR | What the ADR says | What we do here | Why |
| --- | --- | --- | --- |
| [004](../../docs/decisions/004-auth-service.md) | Use an Auth0 custom domain before any user signs in | Use the Auth0 tenant's own domain in staging | Staging has no real users. Production gets a custom domain before launch. The token issuer comes from configuration, so the API does not change. |
| [004](../../docs/decisions/004-auth-service.md) | Auth0 roles on Essentials | Roles live in our Postgres | The Free plan has no role management. Our database gives us one place for access rules. |
| [004](../../docs/decisions/004-auth-service.md) | Send email through Amazon SES | Use Auth0's built-in email sender in staging | No domain yet. The built-in sender is test-only, which is enough for staging. SES comes before production. |
| [003](../../docs/decisions/003-api-runtime-and-compute.md) | Migrations run as a step before new tasks start | Migrations run as the last step of the release job, on a Lambda | Client decision. Releases must be backward compatible (BE-CI-5). |
| [003](../../docs/decisions/003-api-runtime-and-compute.md) | A worker service runs background jobs | No worker yet | Nothing in this milestone needs one. Saves about $18 per month. |
| [014](../../docs/decisions/014-domain-hosting-and-ddos-protection.md) | Cloudflare in front of the API | No Cloudflare | Not needed for staging. |
| [015](../../docs/decisions/015-logging-and-alerting.md) | CloudWatch alarms and a paging tool | No alarms and no alerts. Logs go to PostHog. | Client decision. |
| [008](../../docs/decisions/008-mobile-app-deployments.md) | Builds go to TestFlight, the App Store, and Google Play | Expo builds only, shared by install link | Not publishing to the stores. |

---

## 6. Technology for this milestone

| Layer | Choice | ADR |
| --- | --- | --- |
| Database | PostgreSQL 17 (same major version locally and on RDS) | [001](../../docs/decisions/001-primary-database.md) |
| ORM and migrations | Drizzle ORM and Drizzle Kit. SQL migrations are committed. | [012](../../docs/decisions/012-orm-and-migrations.md) |
| Cloud | AWS, infrastructure in Terraform, separate staging account | [002](../../docs/decisions/002-cloud-provider.md) |
| API | Node.js and TypeScript, Fastify, Zod, REST under `/v1` | [003](../../docs/decisions/003-api-runtime-and-compute.md) |
| API hosting | ECS Fargate (ARM64) behind an Application Load Balancer. API service uses ECS Express Mode. | [003](../../docs/decisions/003-api-runtime-and-compute.md) |
| Migrations | A Lambda function that applies the committed SQL files | This document |
| Deploys | CircleCI with OIDC into AWS. Image tagged with the git SHA. | [003](../../docs/decisions/003-api-runtime-and-compute.md) |
| Auth | Auth0 Universal Login (system browser), Authorization Code with PKCE | [004](../../docs/decisions/004-auth-service.md) |
| Logs and errors | PostHog | [015](../../docs/decisions/015-logging-and-alerting.md) |
| Mobile | Expo and React Native, Expo Router, EAS Build | [013](../../docs/decisions/013-mobile-framework.md), [008](../../docs/decisions/008-mobile-app-deployments.md) |
| Mobile local data | `expo-sqlite` with Drizzle. Screens read from SQLite. | [016](../../docs/decisions/016-mobile-local-database-and-live-queries.md) |
| Tests | Vitest (API), Jest with `jest-expo` (mobile), real Postgres for database tests | [009](../../docs/decisions/009-testing-framework.md) |

```mermaid
flowchart LR
  App["Expo app"] -->|"browser sign-in"| Auth0
  Auth0 -->|"verification and reset email"| Email["Auth0 email sender"]
  App -->|"HTTPS and access token"| ALB["Load balancer"]
  ALB --> API["API on ECS Fargate"]
  API --> RDS[("RDS PostgreSQL")]
  API -->|"Management API"| Auth0
  API -->|"logs and errors"| PostHog
  App -->|"errors"| PostHog
  CI["CircleCI"] -->|"OIDC"| AWS["AWS staging account"]
  CI -->|"invoke, last step"| Lambda["Migration Lambda"]
  Lambda --> RDS
```

---

## 7. Backend requirements

### 7.1 Staging environment (AWS and Terraform)

Everything below is created by Terraform under `infrastructure/`, except the account sign-ups in section 5 and the items marked "manual".

| ID | Requirement | Priority |
| --- | --- | --- |
| BE-INF-1 | Create an AWS Organization, a management account, and a **staging account**. People sign in through IAM Identity Center. No IAM user access keys anywhere. (Manual, then documented.) | Must |
| BE-INF-2 | Terraform state lives in an S3 bucket in the staging account, with versioning and state locking. This replaces the local state noted in the current `infrastructure/README.md`. | Must |
| BE-INF-3 | **Network module.** One VPC across two Availability Zones. Public subnets for the API tasks and the load balancer. Private subnets for the database and the migration Lambda. **No NAT gateway** in staging, to save about $33 per month ([ADR-003](../../docs/decisions/003-api-runtime-and-compute.md)). Security groups: the internet reaches only the load balancer, only the load balancer reaches the API tasks, and only the API tasks and the migration Lambda reach the database. | Must |
| BE-INF-4 | **Database module.** RDS for PostgreSQL 17, `db.t4g.micro`, single-AZ, 20 GB gp3. Not publicly accessible. Encrypted at rest. TLS required. Deletion protection on. Automated backups kept 7 days. The master password is generated and kept in Secrets Manager (RDS managed secret). | Must |
| BE-INF-5 | **Database roles.** A `migrator` role owns the schema and is used only by the migration Lambda. An `app` role has data access only (select, insert, update, delete) and is used by the API. Both are created by an idempotent bootstrap step in the migration Lambda, which runs before the first migration. | Must |
| BE-INF-6 | **Connection budget.** The API uses an in-process connection pool. Set `max tasks × pool size` to at most half of the database's `max_connections` (a `db.t4g.micro` allows roughly 110). Write the numbers in the Terraform variables. No RDS Proxy yet. | Must |
| BE-INF-7 | **Container registry.** One ECR repository for the API image. Tags are git SHAs and cannot be overwritten. Scan on push. A lifecycle rule removes old images but keeps the last 20. | Must |
| BE-INF-8 | **API service.** ECS cluster and an API service on Fargate ARM64, 0.5 vCPU and 1 GB, minimum 1 task and maximum 2. CPU target 50%. Health check on a shallow `/health` route. Created with ECS Express Mode (`aws_ecs_express_gateway_service`). | Must |
| BE-INF-9 | **HTTPS without a domain.** The app calls the HTTPS address that Express Mode gives the service. Terraform outputs it, and the app reads it from its staging variant settings. Confirm in the spike that this works without us owning a domain and that Express Mode supports secret injection and our health check. If it does not, we need a domain and a certificate, or a standard ECS service and load balancer module ([ADR-003](../../docs/decisions/003-api-runtime-and-compute.md)). App code does not change. | Must |
| BE-INF-10 | **Secrets.** Database credentials, the Auth0 Management API client secret, and the PostHog key live in Secrets Manager. The API gets them as injected environment variables. No secret in Terraform variable files, the image, or the repo. | Must |
| BE-INF-11 | **Roles for tasks.** A task execution role (pull image, read the listed secrets, write container output) and a task role (nothing else for now). Least privilege. | Must |
| BE-INF-12 | **Secrets Manager endpoint.** An interface VPC endpoint for Secrets Manager in a private subnet, so the migration Lambda can read its database secrets without a NAT gateway. About $7 per month. Spike alternative: IAM database authentication. | Must |
| BE-INF-13 | **Rebuild test.** Someone other than the author can create the environment from a clean checkout by following the README, and `terraform plan` shows no changes afterward. | Must |

### 7.2 Migration Lambda

| ID | Requirement | Priority |
| --- | --- | --- |
| BE-MIG-1 | A Lambda function (Node.js 22, ARM64) in the private subnets applies the SQL files in `apps/api/drizzle/` with Drizzle's migrator. It does not need Drizzle Kit or other dev tools. | Must |
| BE-MIG-2 | The function is bundled from the same commit as the API image and ships with the SQL files and Drizzle's journal. | Must |
| BE-MIG-3 | It reads the `migrator` and master secrets from Secrets Manager through the endpoint in BE-INF-12. It connects over TLS. | Must |
| BE-MIG-4 | **One run at a time.** Reserved concurrency of 1, plus a Postgres advisory lock inside the runner. A second invocation waits or exits cleanly. | Must |
| BE-MIG-5 | **Safe to repeat.** Running it with nothing pending changes nothing and returns success. | Must |
| BE-MIG-6 | It returns a result the pipeline can read: success or failure, the migrations it applied, and the error if any. Its logs go to CloudWatch, which is Lambda's default. The Lambda has no internet access, so it cannot send logs to PostHog. | Must |
| BE-MIG-7 | Timeout 5 minutes in staging (the Lambda maximum is 15). | Must |
| BE-MIG-8 | The CircleCI deploy role may update and invoke this one function and nothing else in Lambda. | Must |

### 7.3 Delivery pipeline (CircleCI)

| ID | Requirement | Priority |
| --- | --- | --- |
| BE-CI-1 | **Pull request checks:** lint, typecheck, API tests (Vitest, with a Postgres service container), mobile tests (Jest), `terraform fmt` and `validate`, and a Terraform `plan` that is posted for review. | Must |
| BE-CI-2 | **CircleCI signs in to AWS with OIDC only.** One IAM OIDC identity provider in the staging account. No AWS access keys in CircleCI, in repo files, or on laptops for pipeline work. Two roles: a **deploy** role limited to ECR push, ECS deploy, and the migration Lambda (BE-MIG-8), and a **Terraform** role for the infrastructure pipeline. Trust policies check the repository and branch. Each CircleCI job that needs AWS uses a CircleCI context, because the token is only added when the job has one ([ADR-003](../../docs/decisions/003-api-runtime-and-compute.md)). | Must |
| BE-CI-3 | **Expo builds** are started through the Expo GitHub integration, not through a stored Expo token in CircleCI ([ADR-008](../../docs/decisions/008-mobile-app-deployments.md)). | Must |
| BE-CI-4 | **Deploy order on merge to `main`, all in one CircleCI job (the release):** (1) build a `linux/arm64` image once and tag it with the git SHA, (2) push it to ECR, (3) update the API service, (4) smoke test the shallow health URL, (5) **build the migration bundle, update the Lambda, and invoke it. This is the last step that changes anything.** (6) Call the readiness route, a read-only check that the schema and database are in order. Migrations are part of the release, not a separate pipeline. | Must |
| BE-CI-5 | **Releases are backward compatible.** Old and new versions of the API must both work against the schema as it is before and after a migration. In practice, migrations are additive (new tables, new nullable or defaulted columns, new indexes). A rename, a drop, or a type change is split across releases. The review checklist includes this ([ADR-001](../../docs/decisions/001-primary-database.md)). On the first deploy to an empty database, the API starts, `/health` passes, and the first migration creates the tables. | Must |
| BE-CI-6 | **If the migration step fails,** the job fails and nothing is rolled back automatically. Because releases are backward compatible, the new image keeps working on the old schema. A manual rollback redeploys the previous image tag. Document both in a runbook. | Must |
| BE-CI-7 | **Rollback of the API.** A failed health check during step 3 rolls back automatically (Express Mode canary). A manual rollback redeploys the previous image tag. | Must |
| BE-CI-8 | **Terraform changes** run `plan` on pull requests and `apply` only after a manual approval, separately from app deploys. | Must |
| BE-CI-9 | **Source maps** for the API are uploaded to PostHog on deploy, so error stack traces are readable. | Should |

### 7.4 Auth0 staging tenant

Configured with Terraform (`auth0/auth0` provider). Auth0 is the only place that holds passwords and Apple and Google credentials.

| ID | Requirement | Priority |
| --- | --- | --- |
| BE-AUTH-1 | A **staging tenant**, separate from the future production tenant. The issuer is the tenant's own domain. It is a configuration value in the API, not a constant. | Must |
| BE-AUTH-2 | **API resource** with the audience `pack-draft-api-staging` (an identifier, not a web address). Access tokens are short-lived (proposed: 1 hour). | Must |
| BE-AUTH-3 | **Native application** for the staging app variant. Authorization Code with PKCE. Refresh token rotation on. The callback and logout URLs use the app's custom scheme (the bundle ID prefix from D3). Universal Links and App Links are a Should, and need the Apple Team ID and the Android SHA-256 certificate fingerprint. | Must |
| BE-AUTH-4 | **Stay signed in.** Refresh token lifetimes are set so a player who opens the app every day is not asked to sign in again. Confirm the limit on our plan in the spike, because long-lived sessions are an Enterprise feature ([ADR-004](../../docs/decisions/004-auth-service.md)). | Must |
| BE-AUTH-5 | **Email and password connection.** Email verification on. Password policy at least "good". Brute-force protection and suspicious-IP throttling on. | Must |
| BE-AUTH-6 | **Google connection** with our OAuth client IDs. **Apple connection** with a Services ID and key. Both use Auth0's web flow. | Must (Apple depends on D1) |
| BE-AUTH-7 | **Auth emails.** The only emails the product sends are Auth0's **email verification** and **password reset** emails, sent through Auth0's built-in sender. The spike confirms the built-in sender is enough for staging volume. If not, we verify one sender address in Amazon SES. | Must |
| BE-AUTH-8 | **Verification email format.** Decide in the spike between a link (Auth0 default) and a one-time code. Default: link. | Decision needed |
| BE-AUTH-9 | **Post-login Action.** Adds namespaced claims to the access token: `email`, `email_verified`, and the connection used (`identity_provider`). The API reads these. | Must |
| BE-AUTH-10 | **Same email, second sign-in method.** *Tier 1 (Must):* a post-login Action finds an existing account with the same verified email on a different connection and **blocks** the new sign-in with a clear message, for example "This email is already registered with Google. Sign in with Google." Nothing is linked automatically, because linking on an unproven email allows account takeover. *Tier 2 (Should, Decision needed):* a guided flow where the player signs in with the original method, then the accounts are linked. Tier 2 uses Auth0 account linking, which is not on the Free plan. It also needs a small page of ours for the redirect. It raises staging cost by the Essentials plan price. | Tier 1 Must, Tier 2 Should |
| BE-AUTH-11 | **Block disposable email domains** at sign-up with a pre-registration Action. | Should |
| BE-AUTH-12 | **Machine-to-machine application** for our API to call the Management API. Scopes: `read:users` and `update:users`. Nothing else. Cache the token, because the plan includes only 1,000 machine tokens per month. | Must |
| BE-AUTH-13 | **Test users.** A fixed set of pre-verified email test users in the staging tenant. Passwords in Secrets Manager. | Must |

### 7.5 API foundation

| ID | Requirement | Priority |
| --- | --- | --- |
| BE-API-1 | All routes are under `/v1`. Request and response bodies are validated with Zod. Responses use explicit schemas (see BE-SEC-2). | Must |
| BE-API-2 | **Token check.** A Fastify hook verifies the `Authorization: Bearer` access token against Auth0's JWKS (library `jose`), with the audience and issuer taken from configuration. Keys are cached. Expired, wrongly signed, and wrong-audience tokens return 401. | Must |
| BE-API-3 | **Just-in-time account creation.** On the first valid token for a new `sub`, the API creates the internal account and its `auth_identities` row in one transaction, with role `standard`. Two parallel first requests create one account, not two. | Must |
| BE-API-4 | **Status check on every request.** An account whose status is not `active` gets 403, even with a valid token. All accounts are `active` in this milestone. The check is there so a later status needs no API change. | Must |
| BE-API-5 | **Claim sync.** When `email`, `email_verified`, or the sign-in method in the token differ from what we stored, update the stored values. | Must |
| BE-API-6 | **One error format** for every failure: `{ "error": { "code", "message", "details" } }`. The code is stable text the app can switch on (see section 7.7). | Must |
| BE-API-7 | **Rate limits** on username availability checks, verification email resend, profile writes, and admin routes. Limits are per user ID, and per IP for anything before sign-in. Staging has no edge protection in front of the load balancer, so these limits are the only throttle. Staging runs 1 to 2 tasks, so in-memory counters are acceptable. | Must |
| BE-API-8 | **Config.** Extend `src/env.ts` with the Auth0 issuer, audience, Management API settings, the admin email list, the PostHog key, and the app release (git SHA). The API refuses to start in `production` mode if a required value is missing. | Must |
| BE-API-9 | **Health.** `/health` is shallow and needs no database (used by the load balancer and the first smoke test). `/health/ready` checks the database and that the schema is current (used after migrations). | Must |
| BE-API-10 | **Graceful shutdown.** On SIGTERM, the API stops taking requests, finishes in-flight ones, flushes PostHog, and closes the pool. | Must |
| BE-API-11 | **OpenAPI document** generated from the Zod schemas, checked into the repo or served from a non-public route. | Should |

### 7.6 Data model

All tables use the `metadataColumns` helper in `apps/api/src/db/schema/metadata.ts`. Per [the repo's database rule](../../.cursor/rules/database-schema.mdc), `updated_at` and `updated_by` are set in application code in the same transaction as the change. No triggers and no `$onUpdate`.

One migration (`0001_accounts_and_profiles`) replaces the placeholder `users` table. Every foreign key in the product points at `users.id`, never at the Auth0 ID.

| Table | Columns (main ones) | Rules |
| --- | --- | --- |
| `users` | `id` (uuid, permanent), `status` (`active`), `role` (`standard` or `admin`, default `standard`), `email` (nullable), `email_verified`, metadata | `email` is private to the owner and to admins. `status` starts with one value so a later status is a small change. |
| `auth_identities` | `id`, `user_id`, `provider` (`auth0`), `subject` (Auth0 `sub`), `last_sign_in_method`, `last_seen_at` | Unique on `(provider, subject)`. This is the only place the Auth0 ID appears. |
| `profiles` | `user_id` (primary key), `username`, `username_normalized`, `avatar_color`, `visibility` (`public`, `private`), metadata | `username_normalized` has a **unique index**. A row exists only after first-time setup. `avatar_color` is one hex value from a fixed palette of about 12 colors, chosen at random by the server on creation. |
| `role_changes` | `id`, `user_id`, `old_role`, `new_role`, `changed_by`, `changed_at` | Append only. One row for every role change, including promotions from the admin email list. |

There is no seed data in this milestone.

### 7.7 API endpoints

All routes need a valid access token unless noted. The shape below is the contract the app builds against.

| Method and path | Who | Purpose | Notable behavior |
| --- | --- | --- | --- |
| `GET /v1/me` | Any account | Current account and profile | Returns the account (`id`, `status`, `role`, `email`, `emailVerified`, `signInMethod`, `createdAt`), the profile or `null`, and `needsProfileSetup`. Creates the account on first call (BE-API-3). This also feeds the Settings screen. |
| `GET /v1/usernames/{username}/availability` | Any account | Live check while typing | Returns `available` and, if not, a reason (`taken`, `invalid`, `reserved`). Advisory only. The write is the real check. Rate limited. |
| `POST /v1/me/profile` | Any account | First-time setup | Body: `username`. The server picks `avatarColor` and sets `visibility` to the default. `409 PROFILE_EXISTS` if a profile already exists. `409 USERNAME_TAKEN` on a name clash. |
| `PATCH /v1/me/profile` | Any account | Edit profile | Any of `username`, `visibility`, `avatarColor` (must be in the palette). Same username errors. |
| `POST /v1/me/verification-email` | Any account | Resend verification email | Calls Auth0's verification email job. Returns 409 if already verified. Limited to 1 per minute and 5 per hour per user. |
| `GET /v1/profiles/{username}` | Any account | Public profile | See BE-RULE-3. Returns only `username` and `avatarColor`. Not linked from any screen in this milestone. |
| `GET /v1/admin/users` | Admin | Find accounts | Search by username or email. Cursor pagination. Returns `id`, `username`, `email`, `role`, `status`, `createdAt`. |
| `PUT /v1/admin/users/{userId}/role` | Admin | Assign a role | Body: `role`. See BE-RULE-5. Safe to repeat. Writes a `role_changes` row. |
| `GET /health`, `GET /health/ready` | Anyone | Liveness, readiness | No token. |

**Error codes:** `UNAUTHENTICATED` (401), `FORBIDDEN` (403), `NOT_FOUND` (404), `PROFILE_EXISTS` (409), `USERNAME_TAKEN` (409), `ALREADY_VERIFIED` (409), `USERNAME_INVALID` (422), `VALIDATION_ERROR` (422), `RATE_LIMITED` (429).

### 7.8 Business rules

| ID | Rule |
| --- | --- |
| BE-RULE-1 | **Username format (proposed):** 3 to 20 characters. Letters, digits, and underscore. Must start with a letter. Normalized form is lowercase, and `Ace_23` and `ace_23` are the same name. A short list of reserved names (for example `admin`, `support`, `staff`, `packdraft`, `api`) is refused. **Decision needed:** whether to add a profanity filter, and whether usernames can be changed freely or limited (proposal: allowed, at most once every 30 days). |
| BE-RULE-2 | **Uniqueness is enforced by the database.** The API does not check first and then write. It writes and handles the unique-index error, so two people who claim a name at the same moment get one winner and one `USERNAME_TAKEN`. |
| BE-RULE-3 | **Visibility.** The owner sees everything on their own profile. A **public** profile is readable by any signed-in user and shows only `username` and `avatarColor`. A **private** profile returns `404 NOT_FOUND` to everyone but the owner, the same response as a name that does not exist. Email, credit balances, and private transactions are never returned by the public route. Collection data joins the public profile later and follows the same visibility switch. **Decision needed:** the default for new profiles (proposal: public). |
| BE-RULE-4 | **Account linking.** Same-email conflicts follow BE-AUTH-10. The API never links identities on its own. |
| BE-RULE-5 | **Roles.** Every account is `standard` unless an admin changes it. (1) The `ADMIN_EMAILS` setting lists email addresses that become `admin` when the account's email is **verified**. This is the only way to get the first admins. It only promotes. Removing an address from the list does not demote anyone. (2) An admin can set any other account to `standard` or `admin`. (3) An admin cannot change their own role, so the last admin cannot remove themselves. (4) Roles are read from our database on each request, so a change takes effect on the next call. (5) Every change writes a `role_changes` row. |
| BE-RULE-6 | **Avatar.** The avatar is generated, not uploaded. The server assigns a random palette color when the profile is created and stores it, so it is the same on every device. The app draws initials on that color (FE-6). |
| BE-RULE-7 | **Unverified email.** A player with an unverified email can sign in and use the app. `emailVerified` is false and the app shows a banner. Actions that need a verified email check this on the server when those features arrive. After verifying, the app refreshes its token, because the claim reflects the moment the token was issued. |

### 7.9 Security

| ID | Requirement | Priority |
| --- | --- | --- |
| BE-SEC-1 | TLS everywhere: client to load balancer, API to RDS, Lambda to RDS. | Must |
| BE-SEC-2 | **Separate response schemas** for the owner view, the admin view, and the public view. A field is returned only if the schema for that audience lists it. A test fails the build if the public schema gains a private field name. | Must |
| BE-SEC-3 | **Server-side enforcement.** Visibility, ownership, and role are checked in the API. The app hiding a screen or a field is never a safeguard. Private data cannot be reached by guessing an ID or a username. | Must |
| BE-SEC-4 | **Role guard.** One reusable check, `requireRole('admin')`, protects admin routes. A `standard` account gets `403 FORBIDDEN`. The admin dashboard is a later project and will reuse this guard. | Must |
| BE-SEC-5 | **Logs hold no secrets.** JSON logs with a request ID, user ID, and release. Redact `authorization`, cookies, tokens, and anything that looks like a password. Email addresses are not logged. | Must |
| BE-SEC-6 | **Least privilege** for the database roles, task roles, CircleCI roles, and the Management API scopes. | Must |
| BE-SEC-7 | **Dependencies.** Lockfile committed. Installs go through Safe Chain, as the repo README requires. | Must |
| BE-SEC-8 | **Apple relay emails.** "Hide My Email" gives an address that differs from the player's real one. We treat it as a normal email and do not try to match it. An address from the admin list only works if the account's verified email is exactly that address. | Must |

### 7.10 Logging

No alerts, no alarms, and no paging in this milestone. Logs are for people to read.

| ID | Requirement | Priority |
| --- | --- | --- |
| BE-OBS-1 | The API sends its structured logs to **PostHog Logs** (OpenTelemetry over HTTP) with `environment`, `service`, and release tags, and the redactions in BE-SEC-5. | Must |
| BE-OBS-2 | `posthog-node` captures unhandled errors in the API with the same tags. One client per process. | Must |
| BE-OBS-3 | After sign-in, the app and API identify the user to PostHog by **internal user ID**, never by email. | Must |
| BE-OBS-4 | The ECS container output also lands in a CloudWatch log group with 7-day retention. ECS creates it by default. It is a fallback if PostHog is down, and it has no alarms. The migration Lambda logs only to CloudWatch (BE-MIG-6). | Must |
| BE-OBS-5 | Set a **spend limit** in PostHog so a log spike or crash loop cannot start a bill ([ADR-015](../../docs/decisions/015-logging-and-alerting.md)). | Should |

### 7.11 Testing

Per [ADR-009](../../docs/decisions/009-testing-framework.md): Vitest for the API, a real Postgres for anything that touches the database, no database mocks.

| ID | Requirement | Priority |
| --- | --- | --- |
| BE-TST-1 | **Concurrency tests.** (a) Two simultaneous claims of the same username: one wins. (b) The same name in different letter case: one wins. (c) Two parallel first requests for one `sub`: one account. | Must |
| BE-TST-2 | **Visibility tests.** Public profile returns only the allowed fields. Private profile returns 404 to another user. Another user cannot read or change someone else's profile. | Must |
| BE-TST-3 | **Token tests.** A local key pair signs test tokens. Cover expired, wrong audience, wrong issuer, and wrong signature. | Must |
| BE-TST-4 | **Role tests.** A `standard` account gets 403 on admin routes. An admin can list accounts and change a role. An admin cannot change their own role. An address on the admin list is promoted only after its email is verified. Every change writes a `role_changes` row. | Must |
| BE-TST-5 | **Migration tests.** Every migration applies to an empty database in CI, and applying the set twice changes nothing. The Lambda runner is tested against a Postgres container. | Must |
| BE-TST-6 | **Stubs.** The Auth0 Management API is stubbed. Real Auth0 is used only in manual checks on staging. | Must |

---

## 8. Front-end requirements (summary)

The milestone text lists the screens. This section adds what each one needs from the backend. The app is Expo and React Native.

| ID | Requirement | Backend it depends on |
| --- | --- | --- |
| FE-1 | **Sign up and sign in** with email and password, Apple, or Google through Auth0 Universal Login in the system browser. Never an embedded web view. | BE-AUTH-3 to BE-AUTH-6 |
| FE-2 | **Stay signed in** between launches. Tokens are kept in the Keychain and Keystore through the Auth0 SDK. Logout clears them and the local database. | BE-AUTH-4 |
| FE-3 | **Email verification.** Unverified users see a banner with a **Resend** button. The app refreshes its token after the player verifies. | BE-RULE-7, `POST /v1/me/verification-email` |
| FE-4 | **Forgot password** starts from the sign-in page and finishes in the player's email. | BE-AUTH-5, BE-AUTH-7 |
| FE-5 | **First-time profile setup.** After sign-in, if `needsProfileSetup` is true, the player cannot reach the tabs until setup is done. The only field is a username. If the app closes mid-setup, the next launch returns to setup. | `GET /v1/me`, `POST /v1/me/profile` |
| FE-6 | **Generated avatar.** A circle in the profile's `avatarColor` with the player's initials in white. Initials rule: split the username on underscores. With two or more parts, use the first letter of the first two parts. Otherwise use the first two characters. Always uppercase. One shared function, with a unit test. | BE-RULE-6 |
| FE-7 | **Username field** checks availability as the player types (with a short delay). A name taken at save time shows a clear "already taken" message. | `GET /v1/usernames/.../availability`, `USERNAME_TAKEN` |
| FE-8 | **My Profile and Edit Profile.** Show the avatar and username. Edit the username. A **Shuffle color** button picks a new palette color. | `PATCH /v1/me/profile` |
| FE-9 | **Settings.** Show the account email and sign-in method. Switch profile visibility between public and private. Log out. | `GET /v1/me`, `PATCH /v1/me/profile` |
| FE-10 | **Placeholder tabs** for Home, Packs, Collection, Marketplace, Contests, and Profile/Wallet, with logout reachable. This is where the app adopts **Expo Router** ([ADR-013](../../docs/decisions/013-mobile-framework.md)). | None |
| FE-11 | **Local data.** Following ADR-016, profile data is fetched from the API, written to SQLite, and read by screens through live queries. If the client does not approve ADR-016, screens read from API responses instead. | ADR-016 |
| FE-12 | **No offline use.** With no connection, the app shows a clear message and does not queue writes ([ADR-016](../../docs/decisions/016-mobile-local-database-and-live-queries.md)). | None |
| FE-13 | **Per-variant config.** API base URL, Auth0 domain and client ID, and PostHog key come from Expo environment variables for the `staging` variant. No secret goes in the app. | [ADR-008](../../docs/decisions/008-mobile-app-deployments.md) |
| FE-14 | **Errors.** PostHog error capture on, user identified by internal ID after sign-in. | BE-OBS-2, BE-OBS-3 |
| FE-15 | **Staging builds** are made by EAS Build (internal distribution) and installed on testers' phones from an Expo install link. Nothing is submitted to the App Store or Google Play. iOS builds need testers' devices registered under the Apple Developer account (D1). | D1, D3 |
| FE-16 | **No role UI.** Roles are managed through the API. The app does not show or change roles in this milestone. | None |

**Two things the milestone text implies that ADR-004 changes:**

- The **Sign in** and **Forgot password** pages are hosted by Auth0 and branded by us. They are not built as React Native screens. Building them in the app is the "later, in-app screens" option in ADR-004 (about 8 to 12 more engineer-days).
- The Auth0 SDK needs a **development build**. Expo Go will not work for sign-in.

---

## 9. Deliverables

1. Terraform for the staging environment, merged to `main`, with a README that explains how to create and change it.
2. A working CircleCI pipeline for pull requests and for deploys to staging, signing in to AWS with OIDC, with migrations as the last step.
3. The migration Lambda.
4. The configured Auth0 staging tenant, managed in Terraform, with test users.
5. The API on the staging HTTPS address, with the routes in section 7.7.
6. Database migrations.
7. The mobile staging variant, installable on iOS and Android from Expo, with the screens in section 8.
8. The tests listed in section 7.11, passing in CI.
9. Short runbooks: deploy and rollback, run migrations by hand, create the first admins, and what to check when sign-in fails.
10. A short written result for each spike in section 14.

## 10. Acceptance criteria

The milestone is accepted when a reviewer can do each of these on the **staging** app and API.

**Environment and pipeline**

- AC-1. The staging environment can be rebuilt from a clean checkout (BE-INF-13).
- AC-2. A merge to `main` deploys a new image to staging without manual steps. The pipeline shows the migration Lambda as the last step, followed by the read-only readiness check.
- AC-3. The pipeline and its AWS access use OIDC. A search of CircleCI settings and the repo finds no AWS access keys.
- AC-4. A deliberately broken migration fails the pipeline at the last step. The previous API version keeps working.
- AC-5. A bad API image rolls back by itself.
- AC-6. `GET /health` answers over HTTPS on the staging address. The database cannot be reached from the internet.

**Sign-in**

- AC-7. A new player signs up with email and password, receives a verification email, and verifies it. Resend works and is rate limited.
- AC-8. A new player signs up with Google. A new player signs up with Apple on iOS (if D1 is met).
- AC-9. A player resets a forgotten password by email and signs in with the new one.
- AC-10. After closing and reopening the app, and after one day, the player is still signed in.
- AC-11. Signing in again with the same method resolves to the same account ID.
- AC-12. Signing in with a different method that uses an already-registered verified email is blocked with a clear message, and no second account is created.

**Profile and settings**

- AC-13. A first-time player is held at profile setup until a valid username is chosen. Killing the app mid-setup returns to setup.
- AC-14. Two phones claiming the same username at the same time: one succeeds, one sees "already taken". `Ace` and `ace` count as the same name.
- AC-15. Username rules reject names that are too short, too long, contain bad characters, or are reserved.
- AC-16. The profile shows a colored avatar with the right initials. The color is the same on a second device signed in to the same account.
- AC-17. Editing the username and shuffling the color save and show on the next launch.
- AC-18. Visibility set to **private** makes `GET /v1/profiles/{username}` return 404 for another account. Set to **public**, it returns only username and avatar color.
- AC-19. The account email and sign-in method show in Settings and match the account.

**Roles**

- AC-20. An account whose verified email is on the admin list becomes `admin`. An account with the same address that is not yet verified stays `standard`.
- AC-21. An admin finds another account and sets its role to `admin`. The change shows on that account's next request. A `role_changes` row exists.
- AC-22. A `standard` account gets 403 on every admin route. An admin cannot change their own role.

**Quality**

- AC-23. All tests in section 7.11 pass in CircleCI. Concurrency tests are not retried automatically.
- AC-24. API logs and an error thrown in the API each appear in PostHog with the staging tag and release. An error thrown in the app appears too.
- AC-25. Logs contain no tokens, passwords, or email addresses.

## 11. Staging cost impact

Estimates from the ADRs, in US dollars per month, on-demand. They are not committed spend. They follow [ADR-011](../../docs/decisions/011-staging-monthly-cost-estimate.md), with the changes this milestone makes.

| Item | Per month | Note |
| --- | --- | --- |
| RDS `db.t4g.micro`, 20 GB, single-AZ | ~$14 | ADR-002 |
| API: 1 Fargate task (min 1, max 2) | ~$14 | ADR-003 |
| Application Load Balancer | ~$24 | ADR-003 |
| Public IPv4 for the API task | ~$4 | ADR-003 |
| **Subtotal** | **~$56** | ADR-011 shows ~$74 because it includes a worker (~$18). We defer the worker. |
| Secrets Manager endpoint for the migration Lambda | ~$7 | BE-INF-12 |
| Migration Lambda | under $1 | Runs once per deploy |
| Secrets Manager, ECR, logs, data transfer, Terraform state | ~$5 to $10 | Not estimated in the ADRs. Measure after a week. |
| Auth0 staging tenant | $0 | Free plan. Becomes about $35 or more on Essentials if BE-AUTH-10 Tier 2 is chosen. |
| PostHog | $0 | Free tier |
| Expo | $19 plus build usage | ADR-008 budgets about $65 to $200 for builds |
| CircleCI | Plan dependent | Not estimated |
| Apple Developer Program | ~$8 (amortized $99 per year) | One-time per organization |

## 12. Risks

| Risk | Effect | What we do |
| --- | --- | --- |
| Apple Developer account is not ready (D1) | No Sign in with Apple, no iOS builds on testers' phones | Ship email and Google first. Start the account now. |
| Express Mode needs a domain for HTTPS, or lacks a setting we need (BE-INF-9) | We need a domain, or a little more Terraform | Check in the first spike. Fall back to a standard ECS service. App code is the same. |
| A release breaks backward compatibility (BE-CI-5) | The API fails between the deploy and the migration, or after a manual rollback | Additive migrations. Reviews check it. |
| Migration Lambda cannot reach Secrets Manager (BE-INF-12) | Migrations fail | Use the VPC endpoint, or IAM database authentication. Check in a spike. |
| Staging has no edge protection | The load balancer is open to the internet | API rate limits (BE-API-7). Acceptable for staging. |
| No alerts or alarms | A broken staging environment is noticed when someone uses it | Client decision. Logs and errors in PostHog make it quick to diagnose. |
| Auth0 Free plan limits (no account linking, 1-day logs, limited branding) | Tier 2 linking and some polish wait | Tier 1 blocks conflicts safely. Move staging to Essentials if the client wants Tier 2. |
| iOS shows a system consent alert on browser sign-in | Players see a "wants to use auth0.com to sign in" prompt | Use an ephemeral session to remove it. Check password manager autofill in the spike ([ADR-004](../../docs/decisions/004-auth-service.md)). |
| Auth0's built-in email sender is test-only | Verification emails may be limited or land in spam | Fine for staging. Spike checks it. Switch to SES before production. |
| ADRs are still Proposed | A changed ADR changes requirements | Section 6 lists which ADR each layer depends on. |

---

## 13. Decisions needed from the client

| # | Decision | Our default |
| --- | --- | --- |
| 1 | App name and bundle ID prefix (D3). Blocks Auth0 app setup. | None |
| 2 | Is **guided account linking** (BE-AUTH-10 Tier 2) in this milestone? | No. Tier 1 (block with a clear message) only. |
| 3 | Verification email as a **link** or a **code** (BE-AUTH-8) | Link |
| 4 | **Username rules**: format, profanity filter, how often a name can change (BE-RULE-1) | 3 to 20 characters, letters, digits, underscore. No filter. One change per 30 days. |
| 5 | **Default profile visibility** for new accounts (BE-RULE-3) | Public |
| 6 | **Roles.** Two roles, `standard` and `admin`, stored in our database (BE-RULE-5). Admin email list for the first admins (D5). May admins see other accounts' emails? | Yes to all |
| 7 | **Show Sign in with Apple on Android** (it is a web flow there) | Yes, on both platforms |
| 8 | **Approve ADR-016** (screens read from SQLite) for this milestone, or read from API responses | Approve |
| 9 | **Auth0's built-in email sender** for staging, with SES later | Yes |

## 14. Spikes to run first

These come from the ADRs and this document. Each ends with a short written result in the repo, and some can change a requirement above.

1. **Express Mode fit** (BE-INF-9): HTTPS on the default address without a domain, secret injection, health check, and use in public subnets.
2. **Auth0 sign-in on a test device** ([ADR-004](../../docs/decisions/004-auth-service.md)): iOS ephemeral session with password autofill, refresh token lifetime on our plan, link or code for verification, Apple on Android, and whether the built-in email sender is enough.
3. **Staging deploy from CircleCI over OIDC** ([ADR-003](../../docs/decisions/003-api-runtime-and-compute.md)): build, push, deploy, run the migration Lambda last, and roll back once, with no stored AWS keys.
4. **Migration Lambda database access** (BE-INF-12, BE-MIG-3): reading secrets through the VPC endpoint, or using IAM database authentication. Include the first-run role bootstrap.
5. **PostHog Logs from Node** (BE-OBS-1): send API logs over OpenTelemetry and find them in PostHog with the right tags.
6. **Mobile local database** ([ADR-016](../../docs/decisions/016-mobile-local-database-and-live-queries.md)), if approved: migrations on first launch, a live query that updates when sync writes a row, and logout deleting the file.
7. **Expo staging build** ([ADR-008](../../docs/decisions/008-mobile-app-deployments.md)): a staging build from the monorepo installs on an iPhone and an Android phone from an install link, and the sign-in callback returns to the staging variant.
