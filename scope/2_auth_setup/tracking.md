# Milestone 2 — Auth & staging — tracking

Source: [requirements.md](./requirements.md) (detail) · Client-facing summary: [deliverables-sow.txt](./deliverables-sow.txt)

**Legend:** `- [ ]` not started · `- [x]` done · add dates/notes inline as you go.

---

## Client inputs (blockers)

- [ ] **App name + bundle ID prefix** (D3) — chosen and recorded for Auth0 + Expo
- [ ] **Admin email list** (D5) — for `ADMIN_EMAILS` / first admins
- [ ] **Apple Developer Program** (organization) (D1) — or note “deferred; email + Google only”
- [ ] **Google Cloud OAuth client** (D2) — for Auth0 Google connection
- [ ] **Client decisions** — see requirements.md §13 (linking Tier 2, verification link vs code, username rules, default visibility, ADR-016, etc.)

---

## Accounts & access (manual)

- [ ] **AWS** — Organization, staging account, IAM Identity Center; engineers invited; 2FA; no access keys
- [ ] **Auth0** — Staging tenant created; client org owns it; engineers invited
- [ ] **Expo** — Organization + project; EAS Starter; staging env vars; GitHub app linked (no Expo token in CircleCI)
- [ ] **PostHog** — Staging project; billing limit set
- [ ] **CircleCI** — Project connected; contexts for OIDC; no AWS keys stored

---

## Spikes (write short result in repo when done)

- [ ] **Express Mode** — HTTPS URL without owned domain; secrets + health check ([BE-INF-9](../../scope/2_auth_setup/requirements.md))
- [ ] **Auth0 on device** — refresh lifetime, verification email sender, ephemeral iOS session, Apple on Android
- [ ] **CircleCI OIDC deploy** — build, push, deploy, migrate last, rollback once, no keys
- [ ] **Migration Lambda** — Secrets Manager VPC endpoint or IAM DB auth; role bootstrap
- [ ] **PostHog logs from API** — OTel/http ingest + tags
- [ ] **ADR-016 mobile DB** (if approved) — migrations, live query, logout wipes SQLite
- [ ] **EAS staging build** — install link on iOS + Android; Auth0 callback to staging variant

---

## Infrastructure (Terraform / AWS)

- [ ] Remote state: S3 + lock ([BE-INF-2])
- [ ] Network module: VPC, public/private subnets, SGs, no NAT ([BE-INF-3])
- [ ] RDS Postgres 17 module ([BE-INF-4])
- [ ] ECR repository + lifecycle ([BE-INF-7])
- [ ] ECS cluster + Express Mode API service ([BE-INF-8])
- [ ] Secrets Manager: DB, Auth0 M2M, PostHog ([BE-INF-10])
- [ ] Task execution + task roles ([BE-INF-11])
- [ ] Secrets Manager VPC endpoint ([BE-INF-12])
- [ ] Outputs: staging API HTTPS URL for mobile env ([BE-INF-9])
- [ ] Migration Lambda + invoke permissions for deploy role ([BE-MIG-1]–[BE-MIG-8])
- [ ] Rebuild test / README ([BE-INF-13])

---

## CI / CircleCI

- [ ] PR workflow: lint, typecheck, Vitest+Postgres, Jest mobile, terraform fmt/validate/plan ([BE-CI-1])
- [ ] OIDC provider + deploy role (ECR, ECS, migration Lambda) ([BE-CI-2])
- [ ] Terraform role + approval apply workflow ([BE-CI-8])
- [ ] Release job on `main`: image → deploy → smoke → migrate last → ready ([BE-CI-4])
- [ ] Backward-compatible migration review checklist ([BE-CI-5])
- [ ] Rollback runbook ([BE-CI-6], [BE-CI-7])
- [ ] PostHog source maps on deploy ([BE-CI-9]) — should

---

## Auth0 (Terraform)

- [ ] Tenant + API resource audience `pack-draft-api-staging` ([BE-AUTH-1], [BE-AUTH-2])
- [ ] Native app: PKCE, refresh rotation, callback scheme ([BE-AUTH-3])
- [ ] Email/password + verification + brute-force ([BE-AUTH-5])
- [ ] Google connection ([BE-AUTH-6])
- [ ] Apple connection ([BE-AUTH-6]) — when D1 ready
- [ ] Post-login Action (claims) ([BE-AUTH-9])
- [ ] Block same verified email / different connection ([BE-AUTH-10] Tier 1)
- [ ] Disposable email block ([BE-AUTH-11]) — should
- [ ] M2M app + cached token ([BE-AUTH-12])
- [ ] Staging test users in Secrets Manager ([BE-AUTH-13])

---

## API — foundation

- [ ] Auth hook: JWKS, audience, issuer from env ([BE-API-2])
- [ ] JIT user + auth_identity ([BE-API-3])
- [ ] Status + claim sync ([BE-API-4], [BE-API-5])
- [ ] Error envelope ([BE-API-6])
- [ ] Rate limits ([BE-API-7])
- [ ] env.ts: Auth0, ADMIN_EMAILS, PostHog, release ([BE-API-8])
- [ ] /health + /health/ready ([BE-API-9])
- [ ] Graceful shutdown + PostHog flush ([BE-API-10])
- [ ] OpenAPI from Zod ([BE-API-11]) — should

---

## API — data & migrations

- [ ] Replace placeholder users schema: users, auth_identities, profiles, role_changes ([§7.6])
- [ ] Migration `0001_accounts_and_profiles` committed
- [ ] metadataColumns / no $onUpdate per repo rule
- [ ] Admin promotion from ADMIN_EMAILS on verified email ([BE-RULE-5])

---

## API — routes

- [ ] `GET /v1/me`
- [ ] `GET /v1/usernames/:username/availability`
- [ ] `POST /v1/me/profile` (first-time username)
- [ ] `PATCH /v1/me/profile` (username, visibility, avatarColor)
- [ ] `POST /v1/me/verification-email`
- [ ] `GET /v1/profiles/:username` (public shape)
- [ ] `GET /v1/admin/users` + `PUT /v1/admin/users/:userId/role`
- [ ] `requireRole('admin')` guard ([BE-SEC-4])

---

## API — observability & security

- [ ] PostHog logs + exception capture ([BE-OBS-1], [BE-OBS-2])
- [ ] Identify PostHog by internal user id ([BE-OBS-3])
- [ ] Owner vs admin vs public response schemas + test ([BE-SEC-2])
- [ ] Visibility enforced server-side ([BE-SEC-3], [BE-RULE-3])

---

## API — tests (CI)

- [ ] Concurrency: username, JIT user ([BE-TST-1])
- [ ] Visibility ([BE-TST-2])
- [ ] JWT tests with local keys ([BE-TST-3])
- [ ] Role + role_changes ([BE-TST-4])
- [ ] Migrations empty DB + idempotent ([BE-TST-5])
- [ ] Auth0 Management stub ([BE-TST-6])
- [ ] Lambda migration runner against Postgres container ([BE-TST-5])

---

## Mobile — project setup

- [ ] Staging `app.config.ts` variant (bundle id, name, scheme)
- [ ] Expo env: API URL, Auth0 domain/client, PostHog (public keys only)
- [ ] Auth0 SDK + dev build (not Expo Go)
- [ ] Expo Router + placeholder tabs ([FE-10])
- [ ] EAS internal distribution workflow ([FE-15])

---

## Mobile — auth & session

- [ ] Universal Login sign-up/sign-in email, Google, Apple ([FE-1])
- [ ] Secure session + logout clears local DB ([FE-2])
- [ ] Verification banner + resend + token refresh ([FE-3])
- [ ] Forgot password entry point ([FE-4])

---

## Mobile — profile & settings

- [ ] First-time username gate ([FE-5])
- [ ] Initials avatar component + unit test ([FE-6])
- [ ] Username availability debounce ([FE-7])
- [ ] Edit profile + shuffle color ([FE-8])
- [ ] Settings: email, method, visibility, logout ([FE-9])
- [ ] SQLite sync + live queries OR API-only reads ([FE-11]) — per client
- [ ] Offline message, no queued writes ([FE-12])
- [ ] PostHog errors in app ([FE-14])

---

## Documentation & runbooks

- [ ] Infrastructure README (create/change staging)
- [ ] Deploy + rollback runbook
- [ ] Run migrations manually (invoke Lambda)
- [ ] First admins (ADMIN_EMAILS + verify)
- [ ] Sign-in troubleshooting checklist

---

## Acceptance sign-off (staging)

Use [deliverables-sow.txt](./deliverables-sow.txt) AC-1–AC-25.

- [ ] **Infra & pipeline** AC-1–AC-6
- [ ] **Sign-in** AC-7–AC-12
- [ ] **Profile & settings** AC-13–AC-19
- [ ] **Roles** AC-20–AC-22
- [ ] **Quality** AC-23–AC-25