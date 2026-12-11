# Development Auth0, API token check, PostHog and Expo deploys: todo list

Scope source: [scope/2_auth_setup/tracking.md](../../scope/2_auth_setup/tracking.md) (Auth0 Terraform, API foundation, API data and migrations, API routes, API observability and security). Detail: [requirements.md](../../scope/2_auth_setup/requirements.md). Decisions: [ADR-004](../decisions/004-auth-service.md) (Auth0), [ADR-008](../decisions/008-mobile-app-deployments.md) (Expo deploys).

The scope is the **development** environment, not staging. The scope documents say "staging", "CircleCI" and "Express Mode". The repo has `development`, GitHub Actions and a standard ECS service behind an ALB. Wherever the scope says staging, this plan builds development. Staging and production get stub files only (see "Environments" below).

Auth0 has its own tenant per environment. The audience is `pack-draft-api-<environment>`.

**Build order: Terraform, then API, then PostHog, then mobile.**

| Order        | PRs              | What                                                                                                      |
| ------------ | ---------------- | --------------------------------------------------------------------------------------------------------- |
| 1. Terraform | PR 1, PR 2, PR 3 | Secret containers and ECS wiring, the Auth0 module and roots, then the ordered pipeline (Auth0, then API) |
| 2. API       | PR 4, PR 5, PR 6 | Data model, token check and accounts, routes                                                              |
| 3. PostHog   | PR 7             | PostHog logs and errors in the API                                                                        |
| 4. Mobile    | PR 8, PR 9       | Config and libraries (including the PostHog provider), then deploys to Expo                               |
| Docs         | PR 10            | Tracking and READMEs                                                                                      |

## How to use this list

- `[ ]` not started, `[x]` done.
- **You** means you run it on your machine, in Auth0, in Expo, in AWS or in GitHub. The agent does not install packages or tools, run `terraform init`, apply, or push.
- **Agent** means the agent writes the code or docs.
- Each PR is small and merges on its own. Branches are `feat/<short-description>` and commits are `type: description`.
- Never push from the agent. After each PR is committed locally, run `git push -u origin HEAD` yourself.
- Run `pnpm infra:fmt` and `pnpm infra:check` before every infra PR. Run `pnpm check` before every API or mobile PR.
- **Blank values.** Any value the agent needs from you is left blank (empty string in `terraform.tfvars`, empty in `.env.example` and `eas.json`). The file says what to fill in. A blank value never breaks `fmt` or `validate`. Where a blank value would make a real apply wrong, the Terraform has a `precondition` that fails the apply with a clear message.

## Environments

Three Auth0 environments, mirroring the AWS layout. Only development is built.

| Environment | Auth0 tenant | API audience                 | What we build now                                                                |
| ----------- | ------------ | ---------------------------- | -------------------------------------------------------------------------------- |
| development | `<blank>`    | `pack-draft-api-development` | Full root. First apply by you locally, then GitHub Actions on relevant changes.  |
| staging     | `<blank>`    | `pack-draft-api-staging`     | Stub root and stub workflows. Blank `terraform.tfvars`, no state, never applied. |
| production  | `<blank>`    | `pack-draft-api-production`  | Stub root and stub workflows. Same as staging.                                   |

- One shared module, `infrastructure/modules/auth0`, holds every Auth0 resource. Each environment root only sets variables and calls the module.
- Roots live in `infrastructure/auth0/development`, `infrastructure/auth0/staging` and `infrastructure/auth0/production`.
- Staging and production roots are stubs. They have the module call, `variables.tf`, a blank `terraform.tfvars`, a `backend.tf` with a blank bucket, and a README line: "Stub. Not applied. Fill in `terraform.tfvars` and the backend before first use."
- Staging and production tenants are separate Auth0 tenants, never a second application inside the development tenant.
- The workflows follow the existing pattern: one real pipeline for development, and stub workflows for staging (on merge to `main`) and production (on release) that only print "not implemented yet". This applies to both Auth0 (`*-auth0.yml`) and mobile (`*-mobile.yml`).
- The mobile app and the API follow the same split. The API reads `AUTH0_ISSUER` and `AUTH0_AUDIENCE` from env, so nothing in code names an environment. The mobile app has `APP_VARIANT` values `development`, `staging` and `production`, with staging and production values blank.

## Decisions already made

- [x] Scope is `development`. Audience `pack-draft-api-development`.
- [x] Auth0 Terraform lives in its own roots under `infrastructure/auth0/`, separate from the AWS root. Own state, own Auth0 credentials.
- [x] One shared `modules/auth0`. Staging and production are stub roots.
- [x] The first Auth0 apply is local. After that, GitHub Actions plans and applies the Auth0 root when Auth0 files change.
- [x] **One ordered pipeline: checks, then Auth0, then API, then mobile.** It starts on the same event as `development-backend.yml` today (pull request opened, updated or reopened).
  - Each stage runs only when its own files changed. A stage with no changes is skipped, and the next stage still runs.
  - A stage that fails or is cancelled stops every stage after it. A skipped stage does not.
  - Example: a PR that changes only `apps/mobile/` skips Auth0 and API and runs mobile. A PR that changes Auth0 and API files applies Auth0 first, then deploys the API, and skips mobile.
  - One `concurrency` group, `development`, for the whole pipeline.
- [x] **The pipeline is built as one orchestrator that calls reusable workflows.** `development.yml` is the only workflow that listens for pull requests. It runs change detection and a shared check job, then calls `development-auth0.yml`, `development-backend.yml` and `development-mobile.yml` (`workflow_call`) in that order. Each stage workflow also has `workflow_dispatch` and stays in its own file.
- [x] **Where the Expo token lives: a GitHub `development` Environment secret.** Use a robot Expo user with only the access the workflow needs.
- [x] **Where the Auth0 Terraform credentials secret lives: the AWS development root (PR 1).** It is removed when you destroy the development stack, and you put the value in again after a rebuild.
- [x] **iOS is set up in code now and switched off.** iOS config, the iOS workflow steps and the Apple connection are written, but commented out or stubbed with a `TODO(D1)` marker until the Apple Developer account exists.
- [x] **The Auth0 claims namespace for development is `https://packdraft-dev-api.nocturnedev.ca/`.** See "Claims namespace" below.
- [x] **PostHog: the wizard sets up the PostHog client and exception capture. The agent adds pino to OpenTelemetry for logs.** The wizard is not expected to cover Fastify logs.
- [x] **We keep our own `auth_identities` table** (provider, subject), as ADR-004 and requirements 7.6 describe. `users.id` is the only ID used in foreign keys. Auth0's `sub` is stored only in `auth_identities`.
- [x] **Auth0 Terraform credentials live in AWS Secrets Manager, and Terraform manages the secret.** Terraform creates the secret only, never a secret version. You put the value in by hand. CI reads it over OIDC. Nothing about it is stored in GitHub.
- [x] **Mobile deploys to Expo from GitHub Actions** (the former Option B), using `expo/expo-github-action` and an `EXPO_TOKEN`. This departs from ADR-008 and BE-CI-3, which preferred the Expo GitHub app and no stored token. PR 10 records the amendment.
- [x] **Custom native builds are fine.** Auth0 sign-in needs them. The development app is a custom native build made by EAS (internal distribution, `development` update channel). Expo Go is not used.
- [x] **Auth0 Management API access uses the official `auth0` SDK** (`ManagementClient`), which caches its own token. A small port wraps it so tests can stub it.
- [x] **Tokens are verified with `jose`.**
- [x] **No OpenAPI in this milestone.** Nothing is served or generated. The tracking item stays open for a later milestone.
- [x] **PostHog setup starts with PostHog's AI setup helper** (the PostHog wizard), run by you. The agent then reviews and adapts what it wrote to our conventions.
- [x] The Auth0 state key is `development/auth0/terraform.tfstate`. The existing deployer role already reads and writes `development/*` in the state bucket, so the role needs no change for state.
- [x] The API only checks tokens. Sign-in screens are Auth0 Universal Login in the system browser. The mobile app is configuration and libraries only, with no screens.
- [x] Mobile builds and updates run on Expo (EAS). Expo environment variables hold only public values. No secret goes in the app.
- [x] The issuer is the Auth0 tenant's own domain in all environments for now. A custom domain comes before production users.
- [x] Roles live in our Postgres, not in Auth0 (Free plan has no role management).
- [x] Auth0's built-in email sender for verification and reset. SES comes before production.
- [x] `updated_at` and `updated_by` are set in application code in the same transaction as the change. No `$onUpdate`, no triggers.

## Decisions still open (defaults in brackets)

- [ ] **Claims namespace for production and staging** [blank]. Development is decided. Staging and production use their own API hostname when they exist (see "Claims namespace" below).

### Claims namespace

Auth0 only allows custom claims in an access token if their names start with a URL-style namespace that is not an Auth0 domain. The URL does not have to exist or answer requests. It only keeps our names from clashing with standard ones. Usual choices are the company's own domain or the API's address, with a trailing slash, then the claim name, for example `https://packdraft-dev-api.nocturnedev.ca/email`.

- Development: `https://packdraft-dev-api.nocturnedev.ca/`, the same host as the API. It is a domain we control, and it is unique per environment.
- The namespace is a setting, not code. It is `claims_namespace` in the Auth0 module and `AUTH0_CLAIMS_NAMESPACE` in the API. The Auth0 Action and the API must use the same value.
- Claims in the access token: `<namespace>email`, `<namespace>email_verified`, `<namespace>identity_provider`.
- Cost of the choice: it differs per environment, so a token from one environment's tenant never carries another's claim names. If the API hostname changes, change the namespace in the Auth0 module and the API setting in the same release. Tokens issued before then hold the old claim names for up to one hour (the access token lifetime).
- Alternative: one stable namespace on the product's own domain for all environments, for example `https://<product domain>/`. Claim names then never change when we promote. We have no product domain yet, so we use the API host and revisit before production.

---

## Phase 0: Prerequisites (you)

- [x] Create the **development Auth0 tenant** under the client's Auth0 organization. Write its domain into `infrastructure/auth0/development/terraform.tfvars` (`auth0_domain`).
- [x] In that tenant, create a Machine-to-Machine application named `terraform-provider`. Authorize it on the **Auth0 Management API** with the scopes Terraform needs (clients, client grants, resource servers, connections, actions, users, tenant settings). The first apply cannot create the credentials it logs in with.
- [ ] Copy `infrastructure/auth0/.env.example` to `infrastructure/auth0/.env`. Fill in `AUTH0_DOMAIN`, `AUTH0_CLIENT_ID`, `AUTH0_CLIENT_SECRET`. This file is gitignored. It is for the first local apply and break-glass use.
- [ ] Keep the same three values handy. After PR 1 creates the empty Secrets Manager secret `pack-draft/development/auth0-terraform`, you put them in as JSON (`domain`, `client_id`, `client_secret`). Do this before PR 3.
- [ ] Confirm the Auth0 plan (Free) allows what we create: two Actions, one database connection, Google, one native app, one M2M app, one API.
- [ ] Decide the app name and bundle ID prefix (D3). Leave blank until known. Auth0 callback URLs, `app.config.ts` and `eas.json` all read it.
- [ ] Google Cloud OAuth client ID and secret (D2). Leave blank to skip the Google connection.
- [ ] Apple Services ID, Team ID, key ID and private key (D1). Leave blank. The Apple connection and the iOS steps are written but switched off until you fill these in.
- [ ] Admin email list (D5). Leave blank for now. It is a comma list in `ADMIN_EMAILS`.
- [ ] PostHog: create a development project. Keep its project API key and host (`https://us.i.posthog.com` or EU) ready. Set a billing limit.
- [ ] Expo: create the Expo organization (client-owned account, two-factor on) and tell the agent the owner name. Create a robot user with only the access the workflow needs, and an access token for it (`EXPO_TOKEN`). The project itself is created in PR 9.
- [ ] Confirm `aws sts get-caller-identity --profile development-pack-draft` works. The Auth0 root writes secret values to AWS.

Done when: you can run `curl` against the tenant's `/.well-known/openid-configuration`, and `infrastructure/auth0/.env` is filled in.

---

# Part 1: Terraform

## PR 1: Secret containers and ECS wiring

Branch: `feat/ecs-auth-wiring`

This comes first so the secret containers exist before the Auth0 root writes values into them. The API does not read these variables until PR 5, so the new variables are harmless until then.

Agent: `infrastructure/environments/development` and `infrastructure/modules/ecs`

- [x] `variables.tf` in the development root: `auth0_issuer`, `auth0_audience`, `auth0_claims_namespace`, `auth0_management_domain`, `admin_emails`, `posthog_host`. Blank in `terraform.tfvars`, except `auth0_claims_namespace`, which is `https://packdraft-dev-api.nocturnedev.ca/`.
- [x] Secret containers owned by this root (it owns ECS and IAM): `pack-draft/development/auth0-m2m` and `pack-draft/development/posthog` (secret only, no Terraform version). The Auth0 root writes the M2M value in PR 2. You set the PostHog key once by CLI before a task that reads it can start.
- [x] The **Auth0 Terraform credentials secret** `pack-draft/development/auth0-terraform`: an `aws_secretsmanager_secret` and **no secret version**. Terraform never sees the value. No ECS task reads it, so it needs no placeholder. Set `recovery_window_in_days = 0` so a destroy and rebuild of development can reuse the name. Description: "JSON with domain, client_id, client_secret for the Auth0 Terraform provider. Value is set by hand." Not add
      ed to the ECS task or its execution role.
- [x] `modules/ecs/task_definition.tf`:
  - [x] `environment`: `AUTH0_ISSUER`, `AUTH0_AUDIENCE`, `AUTH0_CLAIMS_NAMESPACE`, `AUTH0_MANAGEMENT_DOMAIN`, `ADMIN_EMAILS`, `POSTHOG_HOST`.
  - [x] `secrets`: `AUTH0_M2M_CLIENT_ID` and `AUTH0_M2M_CLIENT_SECRET` (JSON keys of the M2M secret), `POSTHOG_API_KEY`.
- [x] `modules/ecs/iam.tf`: the execution role may `GetSecretValue` on those secret ARNs only. The task role gets nothing new.
- [x] Check the permissions boundary and the deployer role allow reading those secrets (the deployer already has `secretsmanager:*`, and the boundary allows `GetSecretValue`).
- [x] `.github/actions/deploy-ecs`: set `RELEASE` to the git SHA in the new task definition revision.
- [x] Outputs: the three secret ARNs and the Auth0 credentials secret name.

You:

- [x] `pnpm infra:fmt`, `pnpm infra:validate`, `pnpm infra:plan`. Read the plan. It adds three secrets and edits the task definition and one IAM policy.
- [ ] Merge, and let `development-backend.yml` apply and redeploy, or apply locally.
- [x] Put the Auth0 Terraform credentials in the empty secret (this is the only time the value is written, and it stays out of Terraform state):
      `aws secretsmanager put-secret-value --profile development-pack-draft --secret-id pack-draft/development/auth0-terraform --secret-string '{"domain":"<tenant domain>","client_id":"<id>","client_secret":"<secret>"}'`
- [ ] Set the PostHog key now or in PR 7: `aws secretsmanager put-secret-value --profile development-pack-draft --secret-id pack-draft/development/posthog --secret-string '<key>'`.
- [ ] After a destroy and rebuild of development, put the Auth0 credentials value in again. The secret is removed with the stack.

Done when: the plan applies, the task starts with the placeholder secrets, and `https://<api_domain_name>/health` still returns 200.

---

## PR 2: Auth0 Terraform module, development root, staging and production stubs

Branch: `feat/auth0-terraform`

Agent: `infrastructure/modules/auth0`

- [ ] `versions.tf`: `auth0/auth0` (`~> 1.60`), `hashicorp/aws`, `hashicorp/random`.
- [ ] `variables.tf`: `environment`, `project_name`, `api_audience`, `app_scheme`, `ios_bundle_id`, `android_package`, `claims_namespace`, `google_client_id`, `google_client_secret` (sensitive), `apple_services_id`, `apple_team_id`, `apple_key_id`, `apple_private_key` (sensitive), `test_user_emails` (list), `secret_name_prefix`. All strings default blank. In the development `terraform.tfvars`, `claims_namespace` is `https://packdraft-dev-api.nocturnedev.ca/`. It must end with `/`, and a `precondition` checks this.
- [ ] **API resource** (BE-AUTH-1, 2): `auth0_resource_server` with identifier `var.api_audience`, a 1-hour access token, `allow_offline_access = true`.
- [ ] **Native app** (BE-AUTH-3): `auth0_client`, `app_type = native`, grants `authorization_code` and `refresh_token`, refresh token rotation on, callbacks and logout URLs built from `app_scheme`. A `precondition` fails apply if `app_scheme` is blank. Refresh token lifetime set to the longest the Free plan allows (BE-AUTH-4). Confirm the limit in the device spike.
- [ ] **Email and password** (BE-AUTH-5): database connection with email verification on, password policy `good`, brute-force protection and suspicious-IP throttling on. Enabled only for the native app.
- [ ] **Google** (BE-AUTH-6): `count = 0` when `google_client_id` is blank.
- [ ] **Apple** (BE-AUTH-6): written in full, with `count = 0` when `apple_services_id` is blank. That is the stub until D1 exists. The iOS callback and logout URLs on the native app are added only when `ios_bundle_id` is not blank.
- [ ] **Post-login Action** (BE-AUTH-9, 10): `actions/post-login.js`.
  - [ ] Adds `email`, `email_verified` and `identity_provider` to the access token under `claims_namespace`.
  - [ ] Tier 1 account conflict: looks up users with the same verified email on a different connection, and denies the sign-in with a clear message. It never links accounts.
  - [ ] If the lookup cannot reach the Management API, it fails closed and says so in a code comment.
  - [ ] Bound with `auth0_trigger_actions`.
- [ ] **Pre-registration Action** (BE-AUTH-11, should): `actions/pre-user-registration.js` blocks a short list of disposable email domains.
- [ ] **M2M application** (BE-AUTH-12): `auth0_client` non-interactive, with an `auth0_client_grant` on the Management API, scopes `read:users` and `update:users` only. The post-login Action reuses these credentials for its lookup, through Action secrets.
- [ ] **Test users** (BE-AUTH-13): `auth0_user` for each email in `test_user_emails`, `email_verified = true`, password from `random_password`.
- [ ] **Secrets Manager values**: write `{ client_id, client_secret, domain }` for the M2M app into `pack-draft/development/auth0-m2m` (created in PR 1), and the test user passwords into a second secret named from `secret_name_prefix`. The PostHog key is not written here, so it stays out of Terraform state.
- [ ] Outputs: `issuer`, `audience`, `native_client_id`, `m2m_secret_arn`, `test_users_secret_arn`. None is sensitive except the secret ARNs, which are not secret values.

Agent: roots

- [ ] `infrastructure/auth0/development/`: `versions.tf`, `providers.tf` (Auth0 provider reads `AUTH0_*` env vars, AWS provider uses the development profile and `us-west-2`), `backend.tf` (S3 bucket `pack-draft-development-terraform-state-105558605817`, key `development/auth0/terraform.tfstate`, `use_lockfile = true`), `main.tf`, `variables.tf`, `outputs.tf`, `terraform.tfvars` with blanks, and `aws_secretsmanager_secret.auth0_terraform` defined in Terraform so the imported secret is managed there.
- [ ] `infrastructure/auth0/staging/` and `infrastructure/auth0/production/`: same files, **stubs**. Blank `terraform.tfvars`, a `backend.tf` with a blank bucket and a comment, no state, never applied. A README line in each says so.
- [ ] `infrastructure/auth0/.env.example` with blank `AUTH0_DOMAIN`, `AUTH0_CLIENT_ID`, `AUTH0_CLIENT_SECRET`.
- [ ] Scripts in `infrastructure/scripts/` and root `package.json`: `infra:auth0:fmt`, `infra:auth0:validate`, `infra:auth0:plan`, `infra:auth0:apply`. `TF_ENV` selects the root, like the existing scripts. The staging and production roots validate with `-backend=false` only.
- [ ] README: `infrastructure/auth0/README.md` with the bootstrap steps from Phase 0, the apply order, how to set the PostHog secret, and a table of what to fill in per environment.
- [ ] `.gitignore` covers `infrastructure/auth0/.env`.

You:

- [ ] `cd infrastructure/auth0/development && terraform init`. This downloads the Auth0, AWS and random providers.
- [ ] Create the secret by CLI (if not already created) and import it into `infrastructure/auth0/development` so Terraform manages it:
  - [ ] Create: `aws secretsmanager create-secret --profile development-pack-draft --region us-west-2 --name pack-draft/development/auth0-terraform --description "JSON with domain, client_id, client_secret for the Auth0 Terraform provider. Value is set by hand." --tags Key=Name,Value=pack-draft-development-auth0-terraform`
  - [ ] Import: `terraform -chdir=infrastructure/auth0/development import aws_secretsmanager_secret.auth0_terraform "$(aws secretsmanager describe-secret --profile development-pack-draft --region us-west-2 --secret-id pack-draft/development/auth0-terraform --query ARN --output text)"`
- [ ] Fill in `infrastructure/auth0/development/terraform.tfvars` (tenant domain, bundle ID prefix, scheme, claims namespace, test user emails). Leave Google and Apple blank until you have credentials. The claims namespace is `https://packdraft-dev-api.nocturnedev.ca/`.
- [ ] `pnpm infra:fmt`, `pnpm infra:auth0:validate`, `pnpm infra:auth0:plan`. Read the plan and confirm the secret is managed in Terraform (`terraform -chdir=infrastructure/auth0/development state show aws_secretsmanager_secret.auth0_terraform` shows it in state and the plan does not recreate it).
- [ ] `pnpm infra:auth0:apply`. PR 1 must already be applied so the secret containers exist. This first apply is local, and it creates the state in S3 that CI uses from PR 3 on.
- [ ] Check in the Auth0 dashboard: API, native app, connections, Actions, M2M app grants.
- [ ] Fill in `auth0_issuer`, `auth0_audience`, `auth0_claims_namespace`, `auth0_management_domain`, `admin_emails` in `environments/development/terraform.tfvars` from the outputs. Merge so CI redeploys the task with real values.
- [ ] Commit and push.

Done when: the plan applies in development, test users exist and can sign in through Universal Login, the M2M secret holds real values, and staging and production validate with blanks.

---

## PR 3: Ordered development pipeline (checks, Auth0, then API)

Branch: `feat/development-pipeline`

How the pipeline runs (build order, see "Decisions already made"):

```mermaid
flowchart LR
    changes[changes] --> check[check]
    check --> auth0[auth0]
    auth0 --> backend[backend]
    backend --> mobile["mobile (PR 9)"]
```

- `changes` decides which of `auth0`, `backend` and `mobile` have relevant changes.
- `check` runs lint, types and tests once, if anything changed.
- Each stage runs only if it has changes and the stage before it did not fail. A skipped stage does not block the next one.

Agent:

- [ ] Composite action `.github/actions/auth0-credentials`: reads the secret `pack-draft/development/auth0-terraform` (created in PR 1, value put in by you) with the OIDC session already set up, calls `::add-mask::` on each value, and writes `AUTH0_DOMAIN`, `AUTH0_CLIENT_ID` and `AUTH0_CLIENT_SECRET` to `GITHUB_ENV`. It fails with a clear message if the secret has no value yet.
- [ ] **Orchestrator** `.github/workflows/development.yml`. It is the only development workflow that listens for pull requests.
  - [ ] Trigger: pull request opened, updated or reopened (no `paths:` filter, the `changes` job does the filtering), and `workflow_dispatch` with boolean inputs `auth0`, `backend`, `mobile` (all default true) that replace change detection.
  - [ ] `permissions: id-token: write, contents: read` at the top. A called workflow cannot raise these. `concurrency: group: development`, `cancel-in-progress: false`. Called workflows get `secrets: inherit`.
  - [ ] Job `changes`: checks out with enough history, compares the PR base SHA to `HEAD` with `git diff --name-only`, and outputs `auth0`, `backend`, `mobile` as `true` or `false`. No third-party path-filter action. The file lists are:
    - Auth0: `infrastructure/auth0/development/**`, `infrastructure/modules/auth0/**`, `.github/workflows/development-auth0.yml`, `.github/actions/auth0-credentials/**`.
    - Backend: `apps/api/**`, `infrastructure/**` except the two Auth0 paths above, `.github/workflows/development-backend.yml`, and the backend composite actions (`check`, `deploy-ecs`, `deploy-lambdas`, `invoke-lambda`, `push-images`, `terraform-outputs`).
    - Both Auth0 and Backend: `.github/actions/terraform-plan/**`, `.github/actions/terraform-apply/**`.
    - Mobile (added in PR 9): `apps/mobile/**`, `packages/**`, `pnpm-lock.yaml`, `.github/workflows/development-mobile.yml`.
    - A change to `development.yml` itself runs nothing. Test it with `workflow_dispatch`.
  - [ ] Job `check`: runs only if any of the three outputs is true. It runs the existing `./.github/actions/check` with the Postgres service container that `development-backend.yml` has today. The `check` step is removed from the backend workflow so checks run once, before Auth0 changes anything.
  - [ ] Job `auth0`: `needs: [changes, check]`. Runs only if `changes.outputs.auth0 == 'true'` and `check` succeeded. Calls `development-auth0.yml`.
  - [ ] Job `backend`: `needs: [changes, check, auth0]`. Runs only if `changes.outputs.backend == 'true'`, `check` succeeded, and `auth0` did not fail or get cancelled. The condition starts with `!cancelled()` so a skipped `auth0` does not skip it.
  - [ ] Job `mobile` is added in PR 9, with `needs: [changes, check, backend]` and the same pattern.
- [ ] **Auth0 workflow** `.github/workflows/development-auth0.yml`. `on: workflow_call` and `workflow_dispatch` only. It has no pull request trigger.
  - [ ] `environment: development`. Role from `vars.AWS_ROLE_ARN_DEPLOYER`. Third-party actions pinned by commit SHA, using the same pins as the backend workflow.
  - [ ] Steps: checkout, AWS credentials (OIDC), `auth0-credentials`, `terraform-plan` with `working-directory: infrastructure/auth0/development` (format check, init, validate, plan, plan in the job summary), `terraform-apply` with the saved plan.
  - [ ] Final step: write the non-sensitive outputs (`issuer`, `audience`, `native_client_id`) to the job summary. You copy these into Expo's environment variables in PR 9.
  - [ ] Never prints the credentials. The plan has no secret values because the sensitive variables and the M2M secret are marked sensitive.
- [ ] **Backend workflow** `.github/workflows/development-backend.yml` is changed to match:
  - [ ] The `pull_request` trigger and its `paths:` list move to the orchestrator. The workflow keeps `workflow_dispatch` and gains `workflow_call`.
  - [ ] The `concurrency` block and the Postgres service container move to the orchestrator (the service is only needed by the check job). The `check` step is removed.
  - [ ] The Terraform, image push, Lambda deploy, ECS deploy and migrate steps stay as they are.
  - [ ] `workflow_dispatch` on this file runs the deploy without checks. Say so in a comment at the top.
- [ ] **Staging and production stubs** keep their own triggers and only print "not implemented yet": `.github/workflows/staging-auth0.yml` (on pull request merged into `main`, echoes "Staging Auth0 deploy is not implemented yet.") and `.github/workflows/production-auth0.yml` (same trigger as `production-backend.yml`, same echo). They are not part of the development orchestrator.
- [ ] Confirm the deployer role covers what this workflow does: read and write `development/auth0/*` in the state bucket, read the credentials secret, and write secret versions on the M2M secret and the test users secret. No new permission is expected. If the first run fails on one, note it for a deployer change.
- [ ] Add a short "Auth0 deploys" section to the root `README.md` CI/CD part: what triggers it, where the credentials live, and that teardown of the AWS stack does not remove Auth0.

You:

- [ ] Confirm the credentials secret has a value (the `put-secret-value` step in PR 1): `aws secretsmanager get-secret-value --profile development-pack-draft --secret-id pack-draft/development/auth0-terraform --query SecretString --output text` prints JSON.
- [ ] Open a test PR that touches only an Auth0 file, for example a tag or a comment in the module. Check that `check` and `auth0` run (plan in the job summary, apply a no-op) and `backend` is skipped.
- [ ] Open a test PR that touches only `apps/api/`. Check that `auth0` is skipped and `backend` still runs.
- [ ] Open a test PR that touches both. Check that `auth0` finishes before `backend` starts.
- [ ] Break the Auth0 plan on purpose in a throwaway PR (for example an invalid variable). Check that `auth0` fails and `backend` does not run.
- [ ] If you want an approval gate, add required reviewers to the `development` Environment. Applies then wait for you.
- [ ] Commit and push.

Done when: a pull request that changes the Auth0 module or root plans and applies in GitHub Actions without a local run, a pull request that changes only the API skips Auth0 and still deploys the API, and a failed Auth0 stage stops the API stage.

---

# Part 2: API

## PR 4: Data model, migration and real-Postgres test harness

Branch: `feat/accounts-schema`

Agent:

- [ ] Replace the placeholder `apps/api/src/db/schema/users.ts` (name and email). New `users` table:
  - [ ] `id` uuid, default random, primary key. This is the only ID used in foreign keys.
  - [ ] `status` enum, one value `active`.
  - [ ] `role` enum `standard` or `admin`, default `standard`.
  - [ ] `email` text, nullable. `email_verified` boolean, default false.
  - [ ] Spread `metadataColumns`.
- [ ] `auth_identities.ts` (requirements 7.6): `id`, `user_id` (foreign key to `users.id`, not null), `provider` (`auth0`), `subject` (the Auth0 `sub`), `last_sign_in_method`, `last_seen_at`, `metadataColumns`. **Unique on `(provider, subject)`.** Index on `user_id`. This is the only place the Auth0 ID appears.
- [ ] `profiles.ts`: `user_id` primary key and foreign key to `users.id`, `username`, `username_normalized` with a **unique index**, `avatar_color`, `visibility` enum `public` or `private`, `metadataColumns`.
- [ ] `role_changes.ts`: `id`, `user_id`, `old_role`, `new_role`, `changed_by` (nullable for the admin-list promotion), `changed_at`. Append only. No `updated_*` columns.
- [ ] Export all tables from `schema/index.ts`.
- [ ] Generate `0001_accounts_and_profiles` with `pnpm --filter @pack-draft/api db:generate`. Read the SQL. It drops and recreates `users`. The placeholder table holds no real data.
- [ ] Delete the placeholder `GET /users` route (`routes/users.ts`) and its test. Remove the registration in `app.ts`.
- [ ] Test harness: a Vitest `globalSetup` that applies every migration to a throwaway test database on the Postgres from `docker-compose.yml` (CI already has a Postgres service). A helper truncates tables between tests. Existing stub-based tests stay for routes that need no database.
- [ ] Test: apply all migrations to an empty database, then apply them again and confirm nothing changes (BE-TST-5, API side).
- [ ] Keep `apps/api/drizzle/meta/_journal.json` in the API image, because `/health/ready` reads it in PR 5. Check `apps/api/Dockerfile` and add it if missing.

You:

- [ ] `pnpm db:up`, `pnpm --filter @pack-draft/api db:migrate`, `pnpm check`.
- [ ] Commit and push.

Done when: the migration applies to an empty database twice with no change, and `pnpm check` passes.

---

## PR 5: API foundation (config, token check, accounts, errors, health)

Branch: `feat/api-auth-foundation`

You (before the agent starts):

- [ ] `pnpm --filter @pack-draft/api add jose @fastify/rate-limit`. Safe Chain must be on.

Agent: config

- [ ] Extend `apps/api/src/env.ts` (BE-API-8):
  - [ ] `AUTH0_ISSUER`, `AUTH0_AUDIENCE`, `AUTH0_CLAIMS_NAMESPACE`.
  - [ ] `AUTH0_MANAGEMENT_DOMAIN`, `AUTH0_M2M_CLIENT_ID`, `AUTH0_M2M_CLIENT_SECRET`.
  - [ ] `ADMIN_EMAILS` (comma list, lowercased into a set, empty allowed).
  - [ ] `POSTHOG_API_KEY`, `POSTHOG_HOST`, `RELEASE`.
  - [ ] Required in `production` mode. Optional with blank defaults in `development` and `test`.
- [ ] Update `apps/api/.env.example` with every new variable, blank. The names match the ECS variables from PR 1.

Agent: token check (BE-API-2)

- [ ] `plugins/auth.ts`: `jose` `createRemoteJWKSet` for `<issuer>/.well-known/jwks.json`, which caches keys. `jwtVerify` with RS256, issuer and audience from env.
- [ ] Decorate the request with `sub` and the claims `email`, `email_verified`, `identity_provider` (read through `AUTH0_CLAIMS_NAMESPACE`).
- [ ] Every `/v1` route needs a valid token. `/health*` does not.
- [ ] `AppDeps` accepts a local key resolver so tests sign tokens with a local key pair.
- [ ] Expired, wrongly signed, wrong issuer and wrong audience tokens return `401 UNAUTHENTICATED`.

Agent: account loader (BE-API-3, 4, 5, BE-RULE-5)

- [ ] A `preHandler` that, in one transaction:
  - [ ] Takes `pg_advisory_xact_lock(hashtextextended(<provider>:<sub>, 0))`, so two parallel first requests for one `sub` run one after the other and create one user. The unique index on `(provider, subject)` is the backstop.
  - [ ] Selects the `auth_identities` row for `(auth0, sub)` joined to `users`.
  - [ ] If missing, inserts the `users` row (role `standard`) and the `auth_identities` row in the same transaction.
  - [ ] Returns `403 FORBIDDEN` if `status` is not `active`.
  - [ ] Updates `users.email` and `users.email_verified` when the token values differ from stored ones, and `auth_identities.last_sign_in_method` when the sign-in method claim differs. `updated_at` and `updated_by` are set in the same transaction.
  - [ ] Updates `last_seen_at` at most once an hour per user, so a read request does not write on every call.
  - [ ] Promotes to `admin` when `email_verified` is true and the email is in `ADMIN_EMAILS`. Writes a `role_changes` row. Never demotes.
- [ ] The role is read from the database on every request.
- [ ] `GET /v1/me` returns `signInMethod` from the stored `last_sign_in_method`, which the loader keeps in step with the token.

Agent: errors, rate limits, health, shutdown

- [ ] One error format (BE-API-6): `{ "error": { "code", "message", "details" } }`. An `AppError(code, status)` class. A global error handler and not-found handler. Zod validation errors become `VALIDATION_ERROR` (422). Codes: `UNAUTHENTICATED`, `FORBIDDEN`, `NOT_FOUND`, `PROFILE_EXISTS`, `USERNAME_TAKEN`, `ALREADY_VERIFIED`, `USERNAME_INVALID`, `VALIDATION_ERROR`, `RATE_LIMITED`.
- [ ] Rate limits (BE-API-7): `@fastify/rate-limit`, key is user ID, or IP before sign-in. Response uses the error format with `RATE_LIMITED` (429). In-memory counters. Limits are applied per route in PR 6.
- [ ] Keep `/health` shallow and public. Add `/health/ready` (BE-API-9): `select 1`, and compare the applied migration count in `drizzle.__drizzle_migrations` with the entries in the packaged `_journal.json`.
- [ ] Keep the SIGTERM handler in `server.ts`. It already closes in-flight requests and the pool. The PostHog flush joins it in PR 7 (BE-API-10).

Agent: tests

- [ ] Token tests with a local key pair: expired, wrong audience, wrong issuer, wrong signature, missing header (BE-TST-3).
- [ ] Concurrency: two parallel first requests for one `sub` create one `users` row and one `auth_identities` row (BE-TST-1c).
- [ ] Claim sync: a changed `email`, `email_verified` or sign-in method in the token updates the stored values. `last_seen_at` is not rewritten within the hour.
- [ ] Admin promotion: an address on the list is promoted only when `email_verified` is true. A `role_changes` row exists (BE-TST-4, part).
- [ ] Status check: a non-`active` user gets 403.
- [ ] `/health/ready` passes on a migrated database and fails on an empty one.

You:

- [ ] `pnpm check`.
- [ ] Commit and push.

Done when: a request without a valid token gets 401 in the standard error format, a valid test token creates exactly one user, and `pnpm check` passes.

---

## PR 6: API routes, response schemas and role guard

Branch: `feat/api-account-routes`

You (before the agent starts):

- [ ] `pnpm --filter @pack-draft/api add auth0`. Safe Chain must be on.

Agent: shared pieces

- [ ] Username rules in one module (BE-RULE-1): 3 to 20 characters, letters, digits and underscore, starts with a letter, lowercase normalized form, small reserved list (`admin`, `support`, `staff`, `packdraft`, `api`). Unit tests.
- [ ] Avatar palette of about 12 hex colors. The server picks one at random on profile creation.
- [ ] `requireRole('admin')` guard (BE-SEC-4). A `standard` user gets `403 FORBIDDEN`.
- [ ] Three response schemas per profile shape: owner, admin and public (BE-SEC-2). A test fails if the public schema gains a private field name (`email`, `role`, `status`, `visibility` and so on).
- [ ] An `auth0Management` port in `AppDeps`, wrapping the official `auth0` SDK `ManagementClient`. The real one:
  - [ ] Is built from `AUTH0_MANAGEMENT_DOMAIN`, `AUTH0_M2M_CLIENT_ID` and `AUTH0_M2M_CLIENT_SECRET`. The SDK gets and caches its own token. The plan includes only 1,000 machine tokens a month, so one client per process, created once.
  - [ ] Starts the verification email job for a user.
  - [ ] Tests use a stub of the port (BE-TST-6).
        Agent: routes, all under `/v1`, validated with Zod

- [ ] `GET /v1/me`: account (`id`, `status`, `role`, `email`, `emailVerified`, `signInMethod`, `createdAt`), the profile or `null`, and `needsProfileSetup`.
- [ ] `GET /v1/usernames/:username/availability`: `available` plus `taken`, `invalid` or `reserved`. Advisory only. Rate limited.
- [ ] `POST /v1/me/profile`: body `username`. The server sets `avatarColor` and the default visibility. Insert and handle the unique-index error. Return `PROFILE_EXISTS` or `USERNAME_TAKEN` (409). No check then write (BE-RULE-2).
- [ ] `PATCH /v1/me/profile`: any of `username`, `visibility`, `avatarColor` (must be in the palette).
- [ ] `POST /v1/me/verification-email`: `409 ALREADY_VERIFIED` if verified. Otherwise calls the Management port. Limited to 1 per minute and 5 per hour per user.
- [ ] `GET /v1/profiles/:username`: only `username` and `avatarColor`. A private profile returns the same `404 NOT_FOUND` as a missing name to everyone but the owner (BE-RULE-3).
- [ ] `GET /v1/admin/users`: search by username or email, cursor pagination. Admin only. Rate limited.
- [ ] `PUT /v1/admin/users/:userId/role`: body `role`. Safe to repeat. An admin cannot change their own role. Writes a `role_changes` row. Admin only. Rate limited.

Agent: tests (real Postgres)

- [ ] Concurrency: two simultaneous claims of one username, and the same name in different letter case. One wins, one gets `USERNAME_TAKEN` (BE-TST-1a, 1b).
- [ ] Visibility: public shows only `username` and `avatarColor`. Private returns 404 to another user. Another user cannot change someone else's profile (BE-TST-2).
- [ ] Roles: `standard` gets 403 on every admin route. An admin can list and change a role. An admin cannot change their own role. Every change writes a `role_changes` row (BE-TST-4).
- [ ] Verification email: the stub is called once. A verified user gets 409. The limit returns 429.
- [ ] `GET /v1/me` with a locally signed token returns the account and `needsProfileSetup: true`.

You:

- [ ] `pnpm check`.
- [ ] Commit and push. Merge so CI deploys the API to development.
- [ ] With the real Auth0 values from PR 2 in place, sign in as a test user and call `GET /v1/me` on the deployed API. The full walkthrough is in Phase 9.

Done when: all routes in the scope list answer as the requirements describe, the concurrency, visibility and role tests pass, and a real Auth0 token returns 200 on the deployed `GET /v1/me`.

---

# Part 3: PostHog

## PR 7: PostHog in the API

Branch: `feat/api-posthog`

You (before the agent starts): run PostHog's AI setup helper.

- [ ] Set the PostHog key in Secrets Manager if you have not yet (command in PR 1). Use a real key only in the secret, never in code.
- [ ] On the `feat/api-posthog` branch, from `apps/api`, run the PostHog wizard (`npx @posthog/wizard@latest`, the current command is on PostHog's AI setup page) and follow its prompts. It installs `posthog-node` and adds the setup code. The agent does not run installs.
- [ ] Check the wizard's diff before you commit it. It must not put the project key or a `.env` file in git. Commit the wizard's changes as one commit, so the agent's review shows as a separate commit.
- [ ] The wizard is not expected to set up logs. Logs are sent with pino to OpenTelemetry (HTTP), which the agent writes. Read PostHog's Logs docs and tell the agent the exact OpenTelemetry endpoint, header and packages. The tracking file lists this as a spike, so the agent does not guess it. Install the packages the agent names.
- [ ] Tell the agent when the wizard commit is in.

Agent: review and adapt the wizard's output to our conventions. Anything the wizard already did correctly is left alone.

- [ ] One `posthog-node` client per process, at module scope, with `enableExceptionAutocapture: true`. Tags: `environment`, `service=api`, `release`. Skipped when `POSTHOG_API_KEY` is blank, so local development needs no key.
- [ ] The global error handler calls `captureException` with `distinctId` set to the internal user ID (BE-OBS-2, BE-OBS-3). Never the email.
- [ ] On first user creation, call identify with the internal user ID and the role. No email.
- [ ] Configuration: the key, host and release come from `env.ts` (the variables from PR 1 and PR 5). No hard-coded key or host from the wizard.
- [ ] Structured logs (BE-OBS-1): Fastify pino logs go to stdout (CloudWatch) and to PostHog Logs through a pino to OpenTelemetry (HTTP) transport, with `environment`, `service` and `release`. The endpoint, header and package names come from PostHog's docs, as you confirmed. The transport is off when `POSTHOG_API_KEY` is blank.
- [ ] Redaction (BE-SEC-5): pino `redact` for `authorization`, cookies, tokens and password-like keys. Email addresses are not logged. Request logger carries request ID and user ID.
- [ ] An `onClose` hook calls `posthog.shutdown()` so the last batch flushes on SIGTERM (BE-API-10). Order: stop requests, finish in-flight, flush PostHog, close the pool.
- [ ] Test: a log line with an `Authorization` header and an email in the message arrives redacted. The error handler captures with the right `distinctId` (client stubbed).
- [ ] No OpenAPI work in this PR or this milestone (BE-API-11 is deferred).

You:

- [ ] `pnpm check`.
- [ ] Commit and push. Merge so CI deploys.

Done when: on the deployed development API, a log line and a thrown test error show up in PostHog with the `development` tag and the release.

---

# Part 4: Mobile

## PR 8: Mobile configuration and libraries (no screens)

Branch: `feat/mobile-auth-config`

You (before the agent starts):

- [ ] From `apps/mobile`: `npx expo install react-native-auth0`, then install the peer packages it prints. The agent does not run installs.
- [ ] PostHog: run the PostHog wizard in `apps/mobile` (`npx @posthog/wizard@latest`). It sets up `posthog-react-native` and its peer packages for Expo. Check its diff before you commit. The project key goes in the Expo `development` environment (PR 9), never in code or git. Commit the wizard's changes as one commit.
- [ ] Sign-in needs a custom native development build made by EAS. Expo Go will not work.
- [ ] Tell the agent when both installs are in.

Agent:

- [ ] Review and adapt the wizard's PostHog setup to our conventions: key and host read from `src/config.ts`, exception autocapture on, no hard-coded values.
- [ ] Replace `apps/mobile/app.json` with `app.config.ts` (`git mv`, keep history). It reads `APP_VARIANT` (`development`, `staging`, `production`) and sets name, scheme, iOS bundle identifier and Android package per variant. Development uses `<prefix>.dev`. Staging and production are stubs with blank values.
- [ ] Add the `react-native-auth0` config plugin with the Auth0 domain and the variant scheme.
- [ ] `src/config.ts`: reads and checks the public values from `EXPO_PUBLIC_*`: `API_URL`, `AUTH0_DOMAIN`, `AUTH0_CLIENT_ID`, `AUTH0_AUDIENCE`, `POSTHOG_KEY`, `POSTHOG_HOST`. A missing value in a real build fails at startup with the variable name. No secret goes in the app.
- [ ] `apps/mobile/.env.example`, with every value blank.
- [ ] Mount `Auth0Provider` and `PostHogProvider` (exception autocapture on) in `App.tsx`. No login UI. When sign-in lands in a later milestone, identify PostHog by the internal user ID from `GET /v1/me` (BE-OBS-3).
- [ ] Jest test: `config.ts` throws when a required value is missing and returns typed values when all are set.
- [ ] Update `apps/mobile/README.md` with the variables, the dev build requirement, and which outputs fill them (`native_client_id`, issuer and audience from the Auth0 job summary, the API hostname from the development root).

You:

- [ ] Copy `.env.example` to `.env`. Fill the Auth0 values from the PR 3 job summary and the PostHog key.
- [ ] `pnpm check`. Run a dev build on a simulator.
- [ ] Commit and push.

Done when: the dev build starts with a valid `.env`, fails with a clear message when a value is missing, and `pnpm check` passes.

---

## PR 9: Deploy mobile to Expo when mobile code changes

Branch: `feat/mobile-deploy`

GitHub Actions runs `eas build` and `eas update` through `expo/expo-github-action`, with an `EXPO_TOKEN`. It is the last stage of the ordered development pipeline from PR 3: checks, then Auth0, then API, then mobile. It runs only when mobile files changed and the API stage did not fail. A skipped API stage does not stop it.

What triggers a deploy: a change under `apps/mobile/**`, `packages/**` (shared code), `pnpm-lock.yaml` or `.github/workflows/development-mobile.yml`. A change that touches only `apps/api/`, `infrastructure/` or Auth0 files does nothing in Expo.

What a deploy does:

- A change to native inputs (a new native library, `app.config.ts` scheme or bundle ID, a config plugin) changes the fingerprint, so the workflow starts a new EAS build of a custom native app. For example, changing the Auth0 callback scheme from PR 2 forces a new build.
- A JavaScript-only change publishes an update to the `development` channel. Installed development builds pick it up on the next launch. No new build.

You (before the agent starts):

- [ ] In the Expo dashboard, create the project under the client's organization. Tell the agent the owner and slug, or leave them blank and the agent writes blanks.
- [ ] From `apps/mobile`: `eas init` (adds the project ID to the config), and `npx expo install expo-updates`. The agent does not run installs.
- [ ] Add the `EXPO_TOKEN` (the robot user's access token from Phase 0) as a secret on the GitHub `development` Environment.
- [ ] Create the Expo environment `development` and add its variables. Public values only, never a secret:

  | Variable                      | Value comes from                      |
  | ----------------------------- | ------------------------------------- |
  | `EXPO_PUBLIC_API_URL`         | `https://<api_domain_name>`           |
  | `EXPO_PUBLIC_AUTH0_DOMAIN`    | PR 3 job summary (`issuer`)           |
  | `EXPO_PUBLIC_AUTH0_CLIENT_ID` | PR 3 job summary (`native_client_id`) |
  | `EXPO_PUBLIC_AUTH0_AUDIENCE`  | PR 3 job summary (`audience`)         |
  | `EXPO_PUBLIC_POSTHOG_KEY`     | PostHog project key (public)          |
  | `EXPO_PUBLIC_POSTHOG_HOST`    | PostHog host                          |

- [ ] Apple (only when D1 exists): register test devices (`eas device:create`), then remove the `TODO(D1)` comments to switch on the iOS steps, and fill in `ios_bundle_id` and the Apple values in PR 2's tfvars.

Agent:

- [ ] `apps/mobile/eas.json` with three profiles. `development`: internal distribution, a release-type custom native build (not Expo Go, not a dev client), `channel: development`, `environment: development`, auto-increment. `staging` and `production` are stubs with blank values. The profile has an `ios` block (not commented, because JSON has no comments, and it does nothing until an iOS build runs). Its bundle identifier comes from `app.config.ts`, which stays blank until D1.
- [ ] `apps/mobile/app.config.ts` additions: `runtimeVersion: { policy: "fingerprint" }`, `updates.url` built from the blank project ID, `owner` and `extra.eas.projectId`, all blank until you fill them.
- [ ] Orchestrator change in `.github/workflows/development.yml`: add the mobile paths to `changes` (listed in PR 3) and a `mobile` job. It has `needs: [changes, check, backend]`, runs only if `changes.outputs.mobile == 'true'`, `check` succeeded, and `backend` did not fail or get cancelled. It calls `development-mobile.yml` with `secrets: inherit`. This also fills a gap: mobile-only changes were never checked before, and now the shared `check` job covers them.
- [ ] `.github/workflows/development-mobile.yml`: `on: workflow_call` and `workflow_dispatch` only, no pull request trigger.
  - [ ] `permissions: contents: read` (the orchestrator grants it). `environment: development` (for the `EXPO_TOKEN` secret). No AWS sign-in is needed. Third-party actions pinned by commit SHA.
  - [ ] One job, `deploy` (checks already ran in the orchestrator): `expo/expo-github-action` sets up EAS CLI with `EXPO_TOKEN`. Then it compares the current native fingerprint with the last `development` build. If it changed or no build exists, it runs `eas build --profile development --platform android --non-interactive --no-wait`. If not, it runs `eas update --branch development --platform android --non-interactive --message "<commit sha>"`.
  - [ ] Expo's `expo-github-action` repository has a fingerprint-based continuous deploy action for exactly this build-or-update choice. The agent checks Expo's current docs and uses it if it fits, instead of writing the comparison by hand. Pin by SHA.
  - [ ] The iOS build and update steps (`--platform ios`) are written in full, but commented out, each block marked `# TODO(D1): enable when the Apple Developer account exists`. A YAML comment is used because a disabled `if: false` step would still show in every run.
  - [ ] `--no-wait` means the job ends when the build is queued, not when it succeeds. The job summary links to the Expo build page.
  - [ ] The job summary says which path ran (build or update) and why.
- [ ] Stub workflows `staging-mobile.yml` (on pull request merged into `main`) and `production-mobile.yml` (same trigger as `production-backend.yml`), each echoing "not implemented yet". They use blank profile names.
- [ ] Add a "Mobile deploys" section to the root `README.md` and `apps/mobile/README.md`: what triggers a build and what triggers an update, how to install the build from the Expo link, how to roll back an update (republish the previous one), and what to do if Expo is down (`eas build --local`, ADR-008).

You:

- [ ] Run the first Android build by hand so Expo can create the keystore: `eas build --platform android --profile development`. Install it from the link on a phone.
- [ ] Open a PR with a JavaScript-only change under `apps/mobile/`. Check that `development-mobile.yml` runs, an update is published to the `development` channel, no new build starts, and the installed app shows the change after a relaunch.
- [ ] Open a PR that alters native config (for example a new config plugin). Check that a new build starts.
- [ ] Open a PR that changes only `apps/api/`. Check that the `mobile` job is skipped and nothing starts in Expo.
- [ ] Open a PR that changes both `apps/api/` and `apps/mobile/`. Check that `backend` finishes before `mobile` starts.
- [ ] Open a PR that changes only `apps/mobile/`. Check that `auth0` and `backend` are skipped and `mobile` still runs.
- [ ] Commit and push.

Done when: a mobile JavaScript change reaches an installed development build as an update, a native change produces a new build, and an API-only change starts nothing in Expo.

---

## PR 10: Docs and tracking

Branch: `feat/auth0-docs`

Agent:

- [ ] Tick the items in [tracking.md](../../scope/2_auth_setup/tracking.md) for Auth0 (Terraform), API foundation, API data and migrations, and API routes, and the PostHog items under observability.
- [ ] In `tracking.md`, add a note at the top that the first build targets `development`, GitHub Actions replaces CircleCI, and staging and production stubs live in `infrastructure/auth0/` and `.github/workflows/`. Leave "OpenAPI from Zod (BE-API-11)" unchecked and note it is deferred.
- [ ] Update the env table in `apps/api/README.md`.
- [ ] Add a short note to `infrastructure/README.md` listing the new roots and the apply order: deployer, development root (PR 1), Auth0 root first apply (PR 2), then CI for both.
- [ ] No change to ADR-004 or requirements 7.6 for `auth_identities`: the schema follows them.
- [ ] Add a short amendment to ADR-008: the first environment (development) deploys from GitHub Actions on pull request changes with `expo/expo-github-action` and a stored `EXPO_TOKEN`, instead of EAS Workflows through the Expo GitHub app. Say why (one place for CI, the same trigger as the backend and Auth0) and what it costs (a long-lived token in GitHub, and we write or adopt the build-or-update choice). Add the same note to requirements BE-CI-3.

You:

- [ ] Review and commit. Push with `git push -u origin HEAD`.

Done when: the docs agree with the code and the tracking file reflects what is built.

---

## Phase 9: End-to-end check (you, with the agent on call)

- [ ] Change one Auth0 setting in the module on a PR. Confirm the `auth0` stage of the pipeline applies it, and `backend` starts after it and the change shows in the Auth0 dashboard.
- [ ] Install the development build from the Expo link on a phone.
- [ ] Sign in as a test user with Auth0's `/authorize` and PKCE in a browser, or with the dev build. Copy the access token.
- [ ] `curl -H "Authorization: Bearer <token>" https://<api_domain_name>/v1/me` returns the account with `needsProfileSetup: true`.
- [ ] Call it again. The same user ID comes back (AC-11).
- [ ] `POST /v1/me/profile` with a username. Try the same name in a different case from a second test user and see `USERNAME_TAKEN`.
- [ ] Set a test user's email on `ADMIN_EMAILS`. Redeploy. Confirm it becomes `admin` only after the email is verified (AC-20).
- [ ] As that admin, list users and change another user's role. As a `standard` user, get 403 on the same routes (AC-21, AC-22).
- [ ] Sign in with a second method that uses an already registered verified email and confirm the Action blocks it with a clear message (AC-12).
- [ ] In PostHog, find an API log line and a deliberately thrown error with the `development` tag and the release (AC-24). Throw an error in the app and find it too.
- [ ] Search the logs for the test token and the test email. Neither appears (AC-25).

---

## Risks to watch

- **A secret with no value stops the task from starting.** The placeholder versions for the M2M and PostHog secrets in PR 1 exist for this, because the ECS task reads them. The Auth0 Terraform credentials secret has no version and no placeholder on purpose, because no task reads it. Apply order matters: development root (PR 1), Auth0 root first apply (PR 2), then redeploy.
- **The Auth0 workflow fails until you put the credentials value in.** The secret exists from PR 1 with no value. The `auth0-credentials` action fails with a clear message in that case.
- **Auth0 Terraform credentials are the most powerful key in this work.** Keep the `terraform-provider` M2M app scoped to what Terraform needs, and rotate its secret if a laptop or a workflow is compromised.
- **A bad Auth0 apply breaks sign-in for everyone on development.** It runs on pull request updates like the backend does. Two open PRs share the one development tenant and environment, so the last apply wins. Add required reviewers to the `development` Environment if that is too risky.
- **Auth0 runs before the AWS stack in the pipeline.** The secret containers come from the AWS development root, which the backend stage applies. If one PR changes both the secret containers (PR 1 files) and the Auth0 root, the Auth0 stage runs first and cannot write to secrets that do not exist yet. Merge PR 1 and let it deploy before PR 2 is merged. The plan's PR order already does this.
- **A failed Auth0 stage blocks the API and mobile stages.** This is on purpose, so the API never deploys against a half-applied Auth0 change. Fix Auth0 or run `development-backend.yml` by hand with `workflow_dispatch`.
- **`workflow_dispatch` on a stage workflow skips checks.** Checks live in the orchestrator. Use the orchestrator's `workflow_dispatch` when you want checks too.
- **`EXPO_TOKEN` is a long-lived token in GitHub.** Use a robot Expo user with the minimum access, and rotate the token if a workflow is compromised.
- **Two open mobile PRs share one update channel.** Each push publishes to `development`, so the last one wins, the same as the backend.
- **Terraform state holds the M2M secret and test user passwords.** The state bucket is encrypted, private and versioned. The deployer role can read `development/*`, which now includes the Auth0 state.
- **Teardown does not cover Auth0.** `infra-destroy.yml` removes the AWS stack and the secrets, including the Auth0 credentials secret. The Auth0 root's secret writes will drift. After a rebuild, apply PR 1, put the credentials value in again, then re-apply the Auth0 root.
- **The PostHog wizard changes code and may write files.** It can add keys, `.env` files or code that does not match our conventions. Check its diff before committing. The agent reviews it afterward.
- **The `auth0` SDK and the Action share one M2M app.** Both use scopes `read:users` and `update:users`. If the Action needs more, split into a second M2M app rather than widening this one.
- **Expo action names and inputs move.** The fingerprint action and the `eas` flags in PR 9 are checked against Expo's current docs when written. Treat the first run as a test.
- **Build cost.** Each iOS build is about $2 and each Android build about $1 on Starter. Path filters and fingerprint skipping keep most PR updates at an update, not a build. A native change pushed repeatedly to a PR builds each time. Watch the first month.
- **iOS waits on Apple.** The iOS code is written but commented out or stubbed until D1. Without it, only Android builds run. Sign in with Apple and iOS installs wait. Commented-out code can go stale, so recheck the iOS blocks when D1 arrives.
- **A native change from an Auth0 change.** Changing the callback scheme or bundle ID in Terraform means a new mobile build, and the old installed apps will stop returning from sign-in. Change them together.
- **Expo variables are copied by hand.** The Auth0 values move from the PR 3 job summary into Expo's dashboard once. A later Auth0 client change needs the same copy.
- **Free plan limits.** No account linking, no role management, one day of logs. Tier 1 conflict blocking works on Free. Guided linking (Tier 2) does not.
- **The Action lookup needs the Management API.** The Action fails closed if it cannot reach it. That blocks sign-in during a Management API outage, on purpose.
- **Refresh token lifetime on Free.** Long-lived sessions are an Enterprise feature. The device spike confirms how long a daily user stays signed in.
- **Email in the access token.** The claim is only as fresh as the token. After the user verifies their email, the app must refresh its token before the API will see `email_verified: true`.
- **Apple "Hide My Email".** The relay address will not match `ADMIN_EMAILS`. This is expected (BE-SEC-8).
- **Migration order.** The development pipeline deploys the new API before it runs the migration. For a short time the new API runs on the old schema. Acceptable in development. Before staging, make the migration additive or run it first.
- **PostHog Logs endpoint.** Not confirmed in this plan. The wizard does not cover logs, so PR 7 needs the endpoint, header and package names from PostHog's Logs docs before the agent writes the pino to OpenTelemetry transport.
- **The claims namespace is tied to the API hostname.** See "Claims namespace". Changing it later means a coordinated Auth0 and API release.
- **API variables ahead of the API.** PR 1 adds environment variables the API does not read until PR 5. They are harmless, and blank until PR 2's outputs are filled in.
