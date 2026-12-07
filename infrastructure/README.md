# Infrastructure

AWS infrastructure for Pack Draft, defined in Terraform ([ADR-002](../docs/decisions/002-cloud-provider.md), [ADR-003](../docs/decisions/003-api-runtime-and-compute.md)).

```
infrastructure/
  bootstrap/<env>/            Local-only: state bucket (one AWS project per env)
  deployer/<env>/             Local-only: OIDC, permissions boundary, GHA roles
  environments/<env>/         ACM cert, budget, app stack (CI applies this later)
  modules/                    Shared modules (network, database, ecr, ecs, lambda)
  scripts/                    fmt, lint, validate, plan, apply, destroy
  STYLE.md                    Terraform style guide
  .env.example                AWS profile / region (not Terraform variables)
```

Apply `bootstrap/<env>/` and `deployer/<env>/` **only with your local AWS profile**. Never from GitHub Actions. CI later applies `environments/<env>/` only. `TF_ENV` selects the env folder for all three.

| Root                  | Owns                                                                    |
| --------------------- | ----------------------------------------------------------------------- |
| `bootstrap/<env>/`    | State bucket for that AWS project                                       |
| `deployer/<env>/`     | GitHub OIDC provider, permissions boundary, `*-gha-deployer` (one role) |
| `environments/<env>/` | ACM certificate, monthly budget, plus network/database/app              |

The GHA deployer role can only use state under `development/*`. It is denied `bootstrap/*` and `deployer/*` state keys, and denied mutating deployer IAM anchors.

## Prerequisites

- Terraform **1.17.2** or newer (`.terraform-version` is read by tfenv / similar tools)
- AWS credentials for the target account
- Optional: [tflint](https://github.com/terraform-linters/tflint)
- Repo root tools (Node, pnpm, Safe Chain) if you run commands via `pnpm infra:*` — see [root README](../README.md)

### macOS

```sh
brew tap hashicorp/tap
brew install hashicorp/tap/terraform
brew install --cask terraform-linters/tap/tflint
terraform version   # expect 1.17.2+
tflint --version
```

Or use [tfenv](https://github.com/tfutils/tfenv) with the pin in `.terraform-version`.

### Windows

**Option A — winget / Chocolatey (PowerShell as Administrator)**

```powershell
winget install -e --id Hashicorp.Terraform
winget install -e --id TerraformLinters.tflint
terraform version
tflint --version
```

Or with Chocolatey: `choco install terraform` (tflint may need winget or a [manual zip](https://github.com/terraform-linters/tflint/releases)).

**Option B — Scoop**

```powershell
scoop bucket add hashicorp https://github.com/hashicorp/scoop-bucket.git
scoop install terraform
# tflint: use winget or a release zip from GitHub
terraform version
```

**Option C — Manual**

1. Download Terraform **1.17.2** for Windows from [HashiCorp releases](https://releases.hashicorp.com/terraform/) (AMD64 zip).
2. Unzip and put `terraform.exe` on your `PATH`.
3. Download [tflint releases](https://github.com/terraform-linters/tflint/releases) the same way if you want lint.

Configure the [AWS CLI](https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html) or set `AWS_PROFILE` / keys in `.env` (next section).

## Configure

`.env` is AWS auth and `TF_ENV` only. Terraform inputs live in each root’s `terraform.tfvars`.

```sh
cp infrastructure/.env.example infrastructure/.env
```

Edit `infrastructure/.env`:

```sh
TF_ENV=development
AWS_REGION=us-west-2
AWS_PROFILE=development-pack-draft
```

Fill in `infrastructure/bootstrap/development/terraform.tfvars` (`aws_account_id`), `infrastructure/deployer/development/terraform.tfvars` (`state_bucket_name`, `aws_account_id`, `github_owner_id`, `github_repository_id`), and `infrastructure/environments/development/terraform.tfvars` (`api_domain_name`, `budget_email`). Owner/repo IDs come from the GitHub API (`/repos/{owner}/{repo}`); repos created after 2026-07-15 need them for OIDC trust.

```sh
aws sts get-caller-identity --profile development-pack-draft
```

## Everyday commands

From the **repo root**:

```sh
pnpm infra:fmt
pnpm infra:lint
pnpm infra:validate          # environments/$TF_ENV
pnpm infra:plan              # environments/$TF_ENV
pnpm infra:apply             # environments/$TF_ENV
pnpm infra:check             # lint + validate

pnpm infra:bootstrap:validate
pnpm infra:bootstrap:plan
pnpm infra:bootstrap:apply

pnpm infra:deployer:validate
pnpm infra:deployer:plan
pnpm infra:deployer:apply

pnpm infra:destroy            # environments/$TF_ENV (local profile)
pnpm infra:verify-teardown    # tag check after destroy
pnpm infra:destroy:bootstrap  # only after env is empty
```

`TF_ENV` selects `bootstrap/<name>/`, `deployer/<name>/`, and `environments/<name>/`. The first environment is `development`.

VS Code / Cursor: **Tasks: Run Task** → `infra:*`.

## Teardown

Local AWS profile only (`infrastructure/.env`). GitHub Actions destroy (OIDC `gha-deployer` role) lands later; it must never touch bootstrap.

**Order:** destroy the env stack → verify → optionally destroy bootstrap. Deployer is separate and is not removed by these scripts.

| Command                        | Removes                                                                                                                                                                                                                 |
| ------------------------------ | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `pnpm infra:destroy`           | Everything under `environments/$TF_ENV` (network, database, ECR, ECS/ALB, cert, budget, security groups). Runs `pre-destroy.sh` first (stops one-off ECS tasks; deregisters and deletes API task-definition revisions). |
| `pnpm infra:verify-teardown`   | Nothing (read-only). Fails if tagged `Project` + `Environment` resources remain after filtering known leftovers.                                                                                                        |
| `pnpm infra:destroy:bootstrap` | The Terraform state bucket. Refuses if the env state still lists resources.                                                                                                                                             |

**Not removed:** deployer stack (OIDC provider, GHA roles, permissions boundary), DNS CNAMEs (ACM validation and ALB), GitHub Environments and repository variables.

**`protect_resources`:** when `false` (development), ALB deletion protection is off, Aurora skips a final snapshot, ECR force-deletes images, and the ALB access-log bucket force-destroys. When `true`, those protections block a clean destroy until you flip the flag and apply.

**Safety:** scripts refuse `TF_ENV=production` unless `ALLOW_PRODUCTION_DESTROY=1`. You must type the environment name before plan-destroy apply (twice on destroy).

**Verify allowlist** (expected after env destroy, ignored by `verify-teardown`):

- State bucket `${project}-${env}-terraform-state-*`
- `${project}-${env}-gha-deployer`, `${project}-${env}-permissions-boundary`
- GitHub OIDC provider `token.actions.githubusercontent.com`

After destroy, delete the ALB CNAME for the API hostname. After a rebuild, point that CNAME at the new `alb_dns_name` output.

```sh
pnpm infra:destroy            # type the env name at both prompts; answer no / Ctrl-C after reading the plan to dry-run
pnpm infra:verify-teardown
# optional, when you also want the state bucket gone:
pnpm infra:destroy:bootstrap
```

## Bootstrap (once, local)

From the **repo root**.

### 0) Confirm AWS session

```sh
aws sts get-caller-identity --profile development-pack-draft
```

### 1) Format, validate, plan, apply

```sh
pnpm infra:fmt
pnpm infra:bootstrap:validate
pnpm infra:bootstrap:plan
# read the plan
pnpm infra:bootstrap:apply
```

### 2) Migrate bootstrap state to S3

```sh
cd infrastructure/bootstrap/development
terraform output state_bucket_name
cd ../../..
```

Create `infrastructure/bootstrap/development/backend.tf` with that bucket name:

```hcl
terraform {
  backend "s3" {
    bucket       = "pack-draft-development-terraform-state-<ACCOUNT_ID>"
    key          = "bootstrap/terraform.tfstate"
    region       = "us-west-2"
    encrypt      = true
    use_lockfile = true
  }
}
```

```sh
cd infrastructure/bootstrap/development
terraform init -migrate-state
cd ../../..
```

## Deployer (once, local, after bootstrap)

### 1) Fill deployer tfvars from bootstrap outputs

```sh
cd infrastructure/bootstrap/development
terraform output state_bucket_name
cd ../../..
```

Set `state_bucket_name` and `aws_account_id` in `infrastructure/deployer/development/terraform.tfvars`.

### 2) Validate, plan, apply

```sh
pnpm infra:deployer:validate
pnpm infra:deployer:plan
# read trust policies and the boundary
pnpm infra:deployer:apply
```

### 3) Migrate deployer state to S3

Create `infrastructure/deployer/development/backend.tf` (same bucket as bootstrap):

```hcl
terraform {
  backend "s3" {
    bucket       = "pack-draft-development-terraform-state-<ACCOUNT_ID>"
    key          = "deployer/terraform.tfstate"
    region       = "us-west-2"
    encrypt      = true
    use_lockfile = true
  }
}
```

```sh
cd infrastructure/deployer/development
terraform init -migrate-state
cd ../../..
```

### 4) GitHub

1. Create the `development` Environment (required reviewers only if you want an approval gate).
2. Add repository variables from deployer outputs:

```sh
cd infrastructure/deployer/development
terraform output deployer_role_arn
cd ../../..
```

Deployer trust uses the immutable OIDC `sub` (`repo:owner@OWNER_ID/repo@REPO_ID:environment:development`). Set `github_owner_id` / `github_repository_id` in deployer `terraform.tfvars` before apply.

| GitHub variable         | Value                      |
| ----------------------- | -------------------------- |
| `AWS_REGION`            | `us-west-2`                |
| `AWS_ROLE_ARN_DEPLOYER` | `deployer_role_arn` output |

There is one deployer role per environment. Delete the old `AWS_ROLE_ARN_PLAN` and `AWS_ROLE_ARN_TERRAFORM` variables if you added them. After the rename, run `pnpm infra:deployer:plan` and `pnpm infra:deployer:apply` locally: the old `*-gha-plan` and `*-gha-terraform` roles are removed and `*-gha-deployer` is created.

## Development environment (cert + budget)

Each env owns its API hostname, ACM certificate, and monthly budget. After bootstrap exists:

```sh
pnpm infra:validate
pnpm infra:plan
# if cert/budget already exist from an older bootstrap, import them first (see below)
pnpm infra:apply
```

```sh
cd infrastructure/environments/development
terraform output certificate_validation_cname_name
terraform output certificate_validation_cname_value
cd ../../..
```

Add that CNAME at your DNS host, then wait until the certificate is `ISSUED`:

```sh
cd infrastructure/environments/development
aws acm describe-certificate \
  --certificate-arn "$(terraform output -raw certificate_arn)" \
  --profile development-pack-draft \
  --region us-west-2 \
  --query 'Certificate.Status'
cd ../../..
```

Confirm the budget email subscription in your inbox after the budget is under this root.

### Moving cert/budget out of bootstrap state

If bootstrap already managed them, remove from bootstrap state **without destroying**, then import into the env root:

```sh
cd infrastructure/bootstrap/development
terraform state rm aws_acm_certificate.api
terraform state rm aws_budgets_budget.monthly

cd ../../environments/development
terraform init
terraform import aws_acm_certificate.api arn:aws:acm:us-west-2:105558605817:certificate/7ade3ed7-c1e8-4066-9a57-5684d4cc9e0d
terraform import aws_budgets_budget.monthly 105558605817:pack-draft-development-monthly
cd ../../..
```

Then plan bootstrap (no cert/budget destroy) and plan the env (no cert/budget create). You already finished the cert move; only the budget `state rm` / `import` remains.

## Current state

Bootstrap owns the state bucket only. The development env root owns the ACM certificate, monthly budget, and ALB/task security groups; modules cover network, database, ecr, and ecs. Local teardown scripts cover env destroy, tag verify, and bootstrap destroy. No Express Mode. No DynamoDB lock table — remote state uses S3 native lockfiles.
