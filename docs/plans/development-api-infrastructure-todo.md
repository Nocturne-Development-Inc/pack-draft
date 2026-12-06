# Development API infrastructure: todo list

Source plan: `docs/staging_api_infrastructure_0e806988.md`. PR 1 rewrites it for the development environment and renames it to `docs/development_api_infrastructure.md`.

The first environment is **development**, not staging. Development lives in the AWS account behind profile `development-pack-draft`. Staging and production come later, each in its own AWS account with its own bootstrap root (STYLE.md already requires separate accounts).

Region: `us-west-2`. Compute: standard ECS on Fargate (ARM64) behind our own ALB. No Express Mode. Aurora Serverless v2 scaling to zero is the only cost shortcut.

## How to use this list

- `[ ]` not started, `[x]` done.
- **You** means you run it on your machine or in AWS or GitHub. The agent does not install tools, run `terraform init`, apply, or push.
- **Agent** means the agent writes the code or docs.
- Each PR is small and merges on its own. There are no Jira tickets for this work, so branches are `feat/<short-description>` and commits are `type: description` (for example `feat: add infra bootstrap root`).
- Never push from the agent. After each PR is committed locally, run `git push -u origin HEAD` yourself.
- Run `pnpm infra:fmt` and `pnpm infra:check` before every infra PR.

## Decisions already made

- [x] Standard ECS on Fargate, ARM64. No Express Mode.
- [x] HTTPS on a hostname you own. The random ALB name is not used by clients.
- [x] DNS is manual. You add the certificate validation CNAME once and the ALB CNAME after each rebuild.
- [x] Tasks in private subnets, VPC endpoints, no NAT gateway (`nat_mode = "none"` by default).
- [x] Scoped deployer role with a permissions boundary.
- [x] GitHub Actions for everything for now, including tests. CircleCI is not used.
- [x] A teardown path for everything Terraform creates.
- [x] The environment is named `development`. The allowed environment names become `development`, `staging` and `production`. The existing `environments/staging` scaffold is renamed to `environments/development`. Nothing has been created in AWS yet, so there is nothing to migrate.
- [x] Development CI/apply/deploy runs on pull request opened or updated. Staging (stub) on merge to `main`; production (stub) on tagged release. `protect_resources = false` so development can be destroyed and rebuilt freely.

## Decisions still open (defaults in brackets)

- [ ] API hostname, for example `dev-api.<yourdomain>`. **Needed before PR 2.**
- [ ] Approval gate on the `development` GitHub Environment [none: applies and deploys run on merge to `main`. Alternative: add required reviewers so `infra-apply` waits for you].
- [x] One deployer role per environment. No separate plan role: plan and apply run in one job under the `development` Environment, which only the deployer role trusts.
- [ ] Task definition owner [Terraform creates it, CI owns image rollouts].
- [ ] Include the `infra-destroy.yml` workflow as well as the local script [yes].
- [ ] AWS WAF on the ALB [not now].
- [ ] Move bootstrap state into the S3 bucket after creation [yes].
- [ ] Sizing and counts: configurable desired/min/max; development defaults desired 0, min 1, max 2, 0.5 vCPU, 1 GB [as listed].

---

## Phase 0: Prerequisites (you)

- [x] Install Terraform 1.17.2 or newer: `brew install hashicorp/tap/terraform`.
- [x] Install tflint: `brew install --cask terraform-linters/tap/tflint`.
- [x] Confirm both: `terraform version` and `tflint --version`.
- [x] Run `aws login` for profile `development-pack-draft` (the session has expired).
- [x] Copy `infrastructure/.env.example` to `infrastructure/.env`. Set `AWS_PROFILE=development-pack-draft`, `AWS_REGION=us-west-2`, `TF_ENV=development`.
- [x] Confirm the Region in AWS Settings > View all projects > Overview > Additional Info > Region.
- [x] Run `aws freetier get-account-plan-state --profile development-pack-draft`.
- [x] If the plan is `FREE`, check the supported-services list for Aurora Serverless v2, ECS, ELB and VPC endpoints, or upgrade to the paid plan.
- [x] Check the spend limit in AWS Settings > Billing. Raise it if about $140 a month plus usage would hit it.
- [x] Confirm your AWS identity can create IAM roles and an OIDC provider. If an SCP blocks either, stop and tell the agent before PR 2.
- [x] Pick the API hostname and tell the agent.
- [x] Confirm you can add CNAME records at your DNS host.
- [x] Confirm the GitHub repo `Nocturne-Development-Inc/pack-draft` allows creating Environments and repository variables.

Done when: `terraform version` works, `aws sts get-caller-identity --profile development-pack-draft` works, and the plan state and spend limit are known.

---

## PR 1: Doc rewrite and ADR notes

Branch: `feat/development-infra-docs`

Agent:

- [x] Rewrite `docs/staging_api_infrastructure_0e806988.md` for the development environment, and rename it to `docs/development_api_infrastructure.md` (`git mv`). Match the plan: standard ECS, private subnets with endpoints, HTTPS, bootstrap root, OIDC roles, teardown, new cost estimate.
- [x] Remove the Express Mode sections and risks, including "Why Express Mode needs public subnets".
- [x] Add a short amendment to `docs/decisions/003-api-runtime-and-compute.md`:
  - [x] The first environment is `development`. Staging and production follow in their own accounts.
  - [x] Standard ECS, no Express Mode.
  - [x] Tasks in private subnets with VPC endpoints.
  - [x] GitHub Actions OIDC in place of CircleCI.
  - [x] 2 tasks in development.
- [x] Add a short amendment to `docs/decisions/009-testing-framework.md`: tests run on GitHub Actions for now.
- [x] Add a short amendment to `docs/decisions/011-staging-monthly-cost-estimate.md`: the development environment costs about $135 to $140 a month, and staging will have the same shape. Keep the file name.
- [x] Add a short amendment to `docs/decisions/002-cloud-provider.md`: Aurora Serverless v2 for development and staging, S3 `use_lockfile` instead of a DynamoDB lock table.
- [x] Update `infrastructure/README.md` "Current state" and `infrastructure/STYLE.md` "State and environments" (S3 `use_lockfile`, not DynamoDB).

You:

- [x] Review and commit. Push with `git push -u origin HEAD`.

Done when: the doc, the ADR notes, and the infra README all agree.

---

## PR 2: Bootstrap root

Branch: `feat/infra-bootstrap`

Agent: create local-only `infrastructure/bootstrap/<env>/` (state bucket) and `infrastructure/deployer/<env>/` (OIDC, boundary, GHA roles), each with `versions.tf`, `providers.tf`, `variables.tf`, `main.tf`, `outputs.tf`, and one file per concern. ACM cert and monthly budget live in `environments/development/`. `TF_ENV` selects bootstrap, deployer, and environments folders.

- [x] Bootstrap variables: `project_name`, `environment`, `aws_region`, `aws_account_id` (via `terraform.tfvars`).
- [x] `bootstrap/state.tf`: S3 bucket for Terraform state.
  - [x] Versioning on.
  - [x] Server-side encryption on.
  - [x] All public access blocked.
  - [x] Bucket policy denying non-TLS requests.
  - [x] Lifecycle rule to expire old noncurrent versions after 90 days.
- [x] Deployer variables: `github_repository` (`Nocturne-Development-Inc/pack-draft`), `state_bucket_name` (from bootstrap outputs).
- [x] `deployer/github_oidc.tf`: `aws_iam_openid_connect_provider` for `https://token.actions.githubusercontent.com`, audience `sts.amazonaws.com`.
- [x] `deployer/boundary.tf`: permissions boundary policy.
  - [x] Allows ECR, ECS, CloudWatch Logs, `secretsmanager:GetSecretValue`, `iam:PassRole` to `ecs-tasks.amazonaws.com`, and the `ssmmessages` actions.
  - [x] Denies IAM changes outside the `/pack-draft/` path.
- [x] `deployer/deployer_role.tf`: `pack-draft-development-gha-deployer` role.
  - [x] Trust: audience `sts.amazonaws.com` and subject `repo:<repo>:environment:development`, both `StringEquals`.
  - [x] Permissions policy built with `aws_iam_policy_document`, scoped to the services in the plan.
  - [x] IAM actions limited to `role/pack-draft/*` and only with our boundary attached.
  - [x] `iam:PassRole` limited to `role/pack-draft/*` with `iam:PassedToService = ecs-tasks.amazonaws.com`.
  - [x] Explicit deny on the boundary policy, the OIDC provider, and its own role.
  - [x] ACM manage (request/describe/delete/tag) so the env root can own the API certificate.
  - [x] Budgets manage so the env root can own the monthly cost budget.
  - [x] S3 access to state keys under `development/*` only; deny `bootstrap/*` and `deployer/*`.
  - [x] `iam:CreateServiceLinkedRole` for ECS, ELB, RDS and Application Auto Scaling.
- [x] ~~`deployer/plan_role.tf`: `pack-draft-development-gha-plan` role.~~ Removed in PR 7: one deployer role per environment.
- [x] `environments/development/certificate.tf`: `aws_acm_certificate` for `api_domain_name`, DNS validation. No validation resource. Output validation CNAME name and value.
- [x] `environments/development/budget.tf`: monthly `aws_budgets_budget` with an email alert at 80% and 100%.
- [x] Outputs: bootstrap (bucket); deployer (OIDC, boundary, role ARNs); development env (cert ARN, CNAME).
- [x] Dedicated `pnpm infra:bootstrap:*` and `infra:deployer:*` scripts (no `TF_DIR`). `terraform.tfvars` per root; `.env` for AWS auth only.
- [x] Make sure `.gitignore` covers `*.tfstate`, `.terraform/`, `tfplan`, `tfdestroy`.

You:

- [x] Fill in `bootstrap/development/terraform.tfvars`.
- [x] `pnpm infra:fmt`, `pnpm infra:bootstrap:validate`, `pnpm infra:bootstrap:plan`. Read the plan.
- [x] `pnpm infra:bootstrap:apply`.
- [x] Add a `backend "s3"` block for bootstrap (`key = bootstrap/terraform.tfstate`, `use_lockfile = true`). Run `terraform init -migrate-state`.
- [x] Confirm the budget email subscription.
- [x] Split into `bootstrap/development/` and `deployer/development/` (`TF_ENV` selects bootstrap, deployer, and environments).
- [x] Cert moved: `terraform state rm aws_acm_certificate.api` in bootstrap, then `terraform import` into `environments/development`.
- [x] Budget move: `terraform state rm aws_budgets_budget.monthly` in bootstrap, then `terraform import aws_budgets_budget.monthly 105558605817:pack-draft-development-monthly` in development.
- [x] Fill in `environments/development/terraform.tfvars` (`api_domain_name`, `budget_email`).
- [x] `pnpm infra:bootstrap:plan` (output cleanup / no resource destroy), then `pnpm infra:bootstrap:apply` if only outputs change.
- [x] `pnpm infra:validate`, `pnpm infra:plan` for development (no cert/budget create after import).
- [x] Add the ACM validation CNAME at your DNS host.
- [x] Wait until the certificate status is `ISSUED` (`aws acm describe-certificate`).
- [x] Fill in `deployer/development/terraform.tfvars` (`state_bucket_name` from bootstrap outputs).
- [x] `pnpm infra:deployer:validate`, `pnpm infra:deployer:plan`. Read the role trust policies and the boundary.
- [x] `pnpm infra:deployer:apply`.
- [x] Migrate deployer state (`key = deployer/terraform.tfstate`, `use_lockfile = true`) under `deployer/development/`.
- [x] In GitHub, create the `development` Environment. Add required reviewers only if you chose an approval gate.
- [x] In GitHub, add repository variables: `AWS_REGION`, `AWS_ROLE_ARN_DEPLOYER`. (`AWS_ROLE_ARN_PLAN` and `AWS_ROLE_ARN_TERRAFORM` are no longer used.)
- [x] Commit and push.

certificate_arn = "arn:aws:acm:us-west-2:105558605817:certificate/7ade3ed7-c1e8-4066-9a57-5684d4cc9e0d"
certificate_validation_cname_name = "\_4b91899a08a578ee6b279f8742d5b769.packdraft-dev-api.nocturnedev.ca."
certificate_validation_cname_value = "\_80a4adfaa5091fe8671b3bfcaaed96eb.wzccmgtwzk.acm-validations.aws."
state_bucket_name = "pack-draft-development-terraform-state-105558605817"
oidc_provider_arn = "arn:aws:iam::105558605817:oidc-provider/token.actions.githubusercontent.com"
permissions_boundary_arn = "arn:aws:iam::105558605817:policy/pack-draft/pack-draft-development-permissions-boundary"
deployer_role_arn = "arn:aws:iam::105558605817:role/pack-draft/pack-draft-development-gha-deployer"

Done when: the certificate is `ISSUED` under the development env state, bootstrap and deployer state are in S3, and the role ARNs are in GitHub.

---

## PR 3: Network and database modules, S3 backend

Branch: `feat/infra-network-database`

Agent: `modules/network`

- [x] VPC `10.20.0.0/16` with DNS support and hostnames on.
- [x] Two AZs from `data "aws_availability_zones"`.
- [x] Public, private and isolated subnets, two of each. Separate route tables.
- [x] Internet gateway. Public route table with a default route.
- [x] `nat_mode` variable: `none`, `single`, `per_az`, with a `validation` block.
  - [x] `none`: no NAT, no default route in the private tables.
  - [x] `single` and `per_az`: NAT gateways, EIPs, and default routes in the private tables.
- [x] S3 gateway endpoint attached to the private route tables.
- [x] Interface endpoints in the private subnets: `ecr.api`, `ecr.dkr`, `logs`, `secretsmanager`, `ssmmessages`. Private DNS on.
- [x] Endpoint security group: 443 from the private subnet CIDRs. In PR 4, add one ingress rule per task security group in `environments/development/` and remove the CIDR rules from the module.
- [x] `endpoint_az_count` variable (1 or 2). Development sets 1, so each interface endpoint has one network interface.
- [x] Endpoint policies: S3 gateway allows own-account buckets and the ECR layer bucket. Interface endpoints allow only principals from this account. Check image pulls, logs, secrets and ECS Exec in PR 4.
- [x] VPC flow logs (all traffic) to CloudWatch Logs, 30-day retention, delivery role under `/pack-draft/` with the boundary.
- [x] Default security group has no rules. Public subnets do not auto-assign public IPs.
- [x] `deployer/development` change first: the deployer role needs `ec2:CreateFlowLogs`, `ec2:DeleteFlowLogs`, and `iam:PassRole` to `vpc-flow-logs.amazonaws.com`. Run `pnpm infra:deployer:apply` locally before CI applies the environment.
- [x] Outputs: VPC ID and CIDR, subnet IDs per tier, endpoint security group ID.

Agent: `modules/database`

- [x] Variables: `protect_resources`, `min_acu`, `max_acu`, `allowed_security_groups` (map of fixed name to security group ID).
- [x] `aws_rds_cluster`: `aurora-postgresql`, major version 17, `storage_encrypted = true`, `manage_master_user_password = true`, `backup_retention_period = 7`, `deletion_protection = var.protect_resources`, `skip_final_snapshot = !var.protect_resources`.
- [x] `serverlessv2_scaling_configuration`: `min_capacity = 0`, `max_capacity = 1`, `seconds_until_auto_pause = 300`.
- [x] One `aws_rds_cluster_instance`, class `db.serverless`.
- [x] DB subnet group on the isolated subnets.
- [x] Database security group: 5432 from the allowed security groups only. The task security group is passed in from PR 4.
- [x] Outputs: endpoint, port, database name, master secret ARN, security group ID.
- [x] Before writing: confirm Aurora PG 17.x supports scale to zero in `us-west-2`. If not, stop and ask.

Agent: rename the scaffold and update everything that names the environment

- [x] `git mv infrastructure/environments/staging infrastructure/environments/development`.
- [x] `variables.tf`: `environment` default `development`, locked to `development` (same pattern as bootstrap/deployer). `api_domain_name` required for the ACM cert.
- [x] `infrastructure/scripts/_lib.sh`: default `TF_ENV` is `development`.
- [x] `infrastructure/.env.example`: `TF_ENV=development`, `TF_VAR_environment=development`, `AWS_PROFILE=development-pack-draft`, `AWS_REGION=us-west-2`. Update the comment that lists the environment names.
- [x] Root `README.md` lines that say "AWS staging scaffold" and "default staging". `infrastructure/README.md` layout block.
- [x] `infrastructure/STYLE.md` "State and environments": development, staging and production are separate roots in separate AWS accounts.
- [x] `.vscode/tasks.json`: check that no task hard-codes `staging`.
- [x] Your local `infrastructure/.env`: update it the same way (it is gitignored, so you do this).

Agent: `environments/development`

- [x] `backend.tf`: `backend "s3"` with the state bucket, key `development/terraform.tfstate`, `use_lockfile = true`, `encrypt = true`.
- [x] `variables.tf`: change `aws_region` default to `us-west-2` (done). Add `vpc_cidr`, `nat_mode`, `protect_resources` (default `false`), `db_min_acu`, `db_max_acu`.
- [x] `network.tf` and `database.tf` call the modules.
- [x] Update `infrastructure/.env.example` region to `us-west-2`.
- [x] Add outputs for the new IDs.
- [x] Task security group and database SG rule wired in PR 4.

You:

- [x] `pnpm infra:validate`, then `pnpm infra:plan`. Read the plan.
- [x] Do not apply yet if you prefer to wait for PR 4. Applying now is fine and costs the endpoints (about $36 a month with `endpoint_az_count = 1`, about $73 with 2) plus flow log ingestion.

Done when: `pnpm infra:plan` reads and writes state in the S3 bucket and shows only network and database resources.

---

## PR 4: ECR + ECS modules (no alarms)

Branch: `feat/infra-ecs`

Agent: network / database / env SGs

- [x] Network: output `s3_prefix_list_id`. Remove CIDR ingress on the endpoint SG; add task-SG ingress from the env.
- [x] Database: output `master_username`. Wire `allowed_security_groups` with the task SG.
- [x] Env `security_groups.tf`: ALB (80/443 from the internet) and task (3000 from ALB; egress 443 to endpoints + S3 prefix list; egress 5432 to the database SG).

Agent: `modules/ecr`

- [x] ECR repository: immutable tags, scan on push, lifecycle policy keeping the last 10 images, `force_delete = !var.protect_resources`.
- [x] Outputs: repository URL, ARN, name.

Agent: `modules/ecs`

- [x] CloudWatch log group, 7-day retention.
- [x] ECS cluster with Container Insights on, and `aws_ecs_cluster_capacity_providers` for `FARGATE`.
- [x] S3 bucket for ALB access logs: encryption, public access blocked, bucket policy for `logdelivery.elasticloadbalancing.amazonaws.com`, 30-day expiry, `force_destroy = !var.protect_resources`.
- [x] ALB in the public subnets: `enable_deletion_protection = var.protect_resources`, `drop_invalid_header_fields = true`, access logs on.
- [x] Target group: type `ip`, port 3000, protocol HTTP, health check `/health`, short deregistration delay.
- [x] HTTPS listener (443) with the env-root certificate ARN and policy `ELBSecurityPolicy-TLS13-1-2-2021-06`.
- [x] HTTP listener (80) redirecting to 443.
- [x] IAM roles, all with path `/pack-draft/` and the boundary attached:
  - [x] Task execution role: `AmazonECSTaskExecutionRolePolicy` plus `GetSecretValue` on the database secret. Trust with `aws:SourceAccount` and a cluster-scoped `aws:SourceArn`.
  - [x] Task role: `ssmmessages` actions for ECS Exec only.
  - [x] No separate app deploy role. `deploy-api.yml` assumes the `gha-deployer` role from `deployer/`, which already has `ecr:*`, `ecs:*` and `iam:PassRole` to `ecs-tasks.amazonaws.com` for `/pack-draft/` roles.
- [x] Task definition: `awsvpc`, Fargate, ARM64 on Linux, 0.5 vCPU, 1 GB. Container `api`, port 3000, `awslogs` driver, `NODE_ENV=production`. `DB_HOST`, `DB_PORT`, `DB_NAME`, `DB_USER` as env vars. `DB_PASSWORD` from `<secret-arn>:password::`. Initial image is `<ecr-url>:bootstrap` (never pulled while desired count is 0).
- [x] ECS service: `desired_count = var.api_desired_count`, private subnets, no public IP, ECS Exec on, circuit breaker with rollback, health-check grace period, 100% minimum healthy, 200% maximum, `lifecycle { ignore_changes = [task_definition] }`.
- [x] Application Auto Scaling: only when `api_desired_count > 0`; min/max from vars (dev defaults min 1, max 2), target 60% CPU.
- [x] Variables: `api_desired_count` (default `0`), `api_min_capacity` (default `1`), `api_max_capacity` (default `2`), `protect_resources`, ECR URL/ARN, SG IDs, cert ARN, DB connection fields.
- [x] Outputs: ALB DNS name, cluster name, service name, task family.

Agent: `environments/development`

- [x] `ecr.tf` and `ecs.tf` call the modules. Pass the task security group into `modules/database`.
- [x] Output the ALB DNS name with a note that you must point the CNAME at it.

You:

- [x] `pnpm infra:validate`, `pnpm infra:plan`, read the plan.

Done when: the plan applies cleanly with `api_desired_count = 0` and the ALB answers on 443 with a certificate error only if the CNAME is missing.

---

## PR 5: Teardown

Branch: `feat/infra-teardown`

Agent:

- [x] Confirm `protect_resources` drives every protection: ALB deletion protection, Aurora deletion protection and final snapshot, ECR force delete, access log bucket force destroy.
- [x] `infrastructure/scripts/pre-destroy.sh`:
  - [x] Stop running one-off tasks in the cluster.
  - [x] Deregister and delete every task definition revision in the API family.
- [x] `infrastructure/scripts/destroy.sh`:
  - [x] Load `.env`.
  - [x] Refuse `TF_ENV=production` unless an explicit override variable is set.
  - [x] Require typing the environment name.
  - [x] Run `pre-destroy.sh`.
  - [x] `terraform plan -destroy -out=tfdestroy`, show it, ask again, apply that file.
  - [x] Print a reminder to delete the ALB CNAME.
  - [x] Run `verify-teardown.sh`.
- [x] `infrastructure/scripts/verify-teardown.sh`: list resources still tagged `Project=pack-draft` and `Environment=<env>` using `aws resourcegroupstaggingapi get-resources`. Read-only. Exit non-zero if unexpected resources remain (bootstrap/deployer leftovers allowlisted).
- [x] `infrastructure/scripts/destroy-bootstrap.sh`:
  - [x] Refuse if the development state still lists resources.
  - [x] Pull bootstrap state to a local file and switch to a local backend.
  - [x] Empty all versions of the state bucket.
  - [x] Destroy bootstrap.
  - [x] Print what remains: the validation CNAME and the GitHub settings.
- [x] Add `infra:destroy`, `infra:destroy:bootstrap`, and `infra:verify-teardown` to the root `package.json`.
- [x] Add a "Teardown" section to `infrastructure/README.md`: what it removes, what it cannot, the order.

You:

- [x] Dry run: `pnpm infra:plan` then read the `-destroy` plan from `destroy.sh` and answer no at the confirm.
- [x] Do a real destroy and rebuild of development once, early, to prove it works. Update the ALB CNAME after the rebuild.

Done when: a full destroy of development finishes with `verify-teardown.sh` reporting nothing, and a rebuild works.

---

## PR 6: API container and generic Lambda

Branch: `feat/api-container`

Agent:

- [x] `apps/api/Dockerfile`: `linux/arm64`, Node 24, multi-stage pnpm, uid 1000, `dist/` + RDS CA (no `drizzle/`).
- [x] `apps/api/Dockerfile.dockerignore` (repo-root build context).
- [x] `apps/api/src/db/index.ts` pool: `max` 5, `connectionTimeoutMillis` 30s, `idleTimeoutMillis` 10s, TLS in production with RDS CA.
- [x] `apps/api/src/env.ts`: build `DATABASE_URL` from `DB_*` when unset; URL-encode password; tests.
- [x] `apps/api/lambdas/`: shared cached Secrets Manager helper; `migrate` handler + Dockerfile; `src/db/migrate.ts` runner; `db:migrate:prod`.
- [x] Generic `infrastructure/modules/lambda` (ECR image in); development ECR-per-lambda, shared lambda SG, `lambda_image_tags`.
- [x] Deployer: Lambda IAM + PassRole to `lambda.amazonaws.com`; boundary VPC ENI actions.
- [x] Confirm `/health` is liveness-only; SIGTERM still closes the pool.
- [x] Update `apps/api/README.md` and modules README.

You:

- [x] `pnpm install` (if `@aws-sdk/client-secrets-manager` is not in `node_modules` yet), then `pnpm check`.
- [x] Apply deployer, then development (creates migrate ECR; function waits for `lambda_image_tags`).
- [x] Optional: build both images locally; run the migrate image against `docker compose` Postgres.

Done when: the API image builds for arm64, the migrate lambda image builds, and `pnpm check` passes.

---

## PR 7: GitHub Actions workflows

Branch: `feat/github-workflows`

Agent: one workflow per environment, built from composite actions in `.github/actions/`. AWS jobs set `permissions: id-token: write, contents: read`, pin third-party actions by commit SHA, and read the role ARN from a repository variable. One deployer role per environment.

Environment promotion: development on PR opened/updated; staging stub on PR merged to `main`; production stub on tagged release.

- [x] `development.yml`: one job, `development` Environment, deployer role (`AWS_ROLE_ARN_DEPLOYER`). Steps in order:
  - [x] `check`: format check, lint, type check, test, build (Postgres service container).
  - [x] `terraform-plan`: `fmt -check`, `init`, `validate`, `plan`; plan written to the job summary.
  - [x] `terraform-apply`: apply the saved plan.
  - [x] `terraform-outputs`: read ECR, ECS, and lambda outputs (no sensitive outputs).
  - [x] `push-images`: build and push the API image and every `apps/api/lambdas/*/Dockerfile` image (arm64, git SHA tag).
  - [x] `deploy-lambdas`: `update-function-code`, wait for `function-updated`.
  - [x] `deploy-ecs`: new task definition from the latest revision, update the service, wait for stable.
  - [x] `invoke-lambda`: run `migrate` last; fail on `FunctionError`.
  - [x] `concurrency` group `development`, no cancel in progress.
- [x] `infra-destroy.yml`: manual dispatch only, a typed confirmation input, the `development` Environment, the deployer role. Same steps as `destroy.sh`. Never touches bootstrap.
- [x] `staging.yml` stub: on PR merged into `main`.
- [x] `production.yml` stub: on tagged GitHub Release published.
- [x] Remove the plan role from the deployer root.
- [x] Add a `.github/PULL_REQUEST_TEMPLATE.md`.
- [x] Add a short "CI/CD" section to the root `README.md`.

You:

- [ ] `pnpm infra:deployer:plan`, read it. It should destroy `*-gha-plan` and replace `*-gha-terraform` with `*-gha-deployer` (an IAM role name change replaces the role). Then `pnpm infra:deployer:apply`.
- [ ] In GitHub, set `AWS_ROLE_ARN_DEPLOYER` from `terraform output deployer_role_arn`, and delete `AWS_ROLE_ARN_PLAN` and `AWS_ROLE_ARN_TERRAFORM`.
- [ ] Open a test PR and check `development` runs and assumes the deployer role.

Done when: `development` runs on a PR and the plan appears in the job summary.

---

## Phase 8: First deploy (you, with the agent on call)

- [ ] Merge PRs 1 to 7 in order.
- [ ] Confirm `infra-apply` created everything with `api_desired_count = 0`.
- [ ] Merge any API change under `apps/api/` (or run `deploy-api` by hand) so the first API and migrate images are pushed.
- [ ] Set `lambda_image_tags = { migrate = "<sha>" }` and apply so Terraform creates the migrate function; confirm invoke exits without `FunctionError`.
- [ ] Confirm the first task definition revision exists.
- [ ] Set `api_desired_count = 2` in the development variables, merge, and let `infra-apply` run.
- [ ] Wait for the service to be stable (2 running tasks, 2 healthy targets).
- [ ] Add the ALB CNAME at your DNS host: `<api_domain_name>` to the ALB DNS name.
- [ ] `curl https://<api_domain_name>/health` returns 200.
- [ ] Confirm the first request after a database pause works (about 15 seconds, within the pool timeout).
- [ ] Check logs in CloudWatch, the Container Insights view, and that alarms exist and are in `OK`.
- [ ] Test ECS Exec once: `aws ecs execute-command` into a task.
- [ ] Test a bad deploy on purpose (an image that fails the health check) and confirm the circuit breaker rolls back.
- [ ] Run the teardown and rebuild once (see PR 5).

---

## Risks to watch

- A new-account guardrail (SCP) blocks an OIDC provider or role creation. Checked in Phase 0.
- Aurora PG 17.x does not scale to zero in `us-west-2`. Checked before PR 3.
- The deployer role policy is too tight or too loose. Tune it from the first plan and apply. Treat it as the most powerful identity in the account.
- Task definition changes in Terraform (env vars, CPU) do not roll out on their own because of `ignore_changes`. The next `deploy-api` run picks them up.
- Tasks have no outbound internet until `nat_mode` is set.
- Pooled connections keep Aurora awake and raise cost. Keep the pool small with an idle timeout.
- Cost: about $135 to $140 a month, from our own list-price arithmetic. Not verified.
