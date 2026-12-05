# Infrastructure

AWS infrastructure for Pack Draft, defined in Terraform ([ADR-002](../docs/decisions/002-cloud-provider.md), [ADR-003](../docs/decisions/003-api-runtime-and-compute.md)).

```
infrastructure/
  bootstrap/                  Local-only: state bucket, ACM cert, budget
  deployer/                   Local-only: OIDC, permissions boundary, GHA roles
  environments/development/   Root module (scaffold; CI applies this later)
  modules/                    Shared modules (network, database, app — next)
  scripts/                    fmt, lint, validate, plan, apply
  STYLE.md                    Terraform style guide
  .env.example                AWS profile / region (not Terraform variables)
```

Apply `bootstrap/` and `deployer/` **only with your local AWS profile**. Never from GitHub Actions. CI later applies `environments/<name>/` only.

| Root | Owns |
| --- | --- |
| `bootstrap/` | State bucket, ACM certificate, monthly budget |
| `deployer/` | GitHub OIDC provider, permissions boundary, `*-gha-terraform`, `*-gha-plan` |

The GHA terraform role can only use state under `development/*`. It is denied `bootstrap/*` and `deployer/*` state, and denied mutating deployer IAM anchors and the bootstrap certificate.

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

Fill in `infrastructure/bootstrap/terraform.tfvars` (`aws_account_id`, `api_domain_name`, `budget_email`).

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
```

`TF_ENV` selects `environments/<name>/` only. Bootstrap and deployer use their own scripts (no directory override). The first environment is `development`.

VS Code / Cursor: **Tasks: Run Task** → `infra:*`.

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

### 2) ACM validation CNAME

```sh
cd infrastructure/bootstrap
terraform output certificate_validation_cname_name
terraform output certificate_validation_cname_value
cd ../..
```

Add that CNAME at your DNS host.

### 3) Wait until the certificate is ISSUED

```sh
cd infrastructure/bootstrap
aws acm describe-certificate \
  --certificate-arn "$(terraform output -raw certificate_arn)" \
  --profile development-pack-draft \
  --region us-west-2 \
  --query 'Certificate.Status'
cd ../..
```

### 4) Migrate bootstrap state to S3

```sh
cd infrastructure/bootstrap
terraform output state_bucket_name
cd ../..
```

Create `infrastructure/bootstrap/backend.tf` with that bucket name:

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
cd infrastructure/bootstrap
terraform init -migrate-state
cd ../..
```

### 5) Confirm the budget email

Check your inbox for the AWS Budgets subscription and confirm it.

## Deployer (once, local, after bootstrap)

### 1) Fill deployer tfvars from bootstrap outputs

```sh
cd infrastructure/bootstrap
terraform output state_bucket_name
terraform output certificate_arn
cd ../..
```

Set `state_bucket_name`, `certificate_arn`, and `aws_account_id` in `infrastructure/deployer/terraform.tfvars`.

### 2) Validate, plan, apply

```sh
pnpm infra:deployer:validate
pnpm infra:deployer:plan
# read trust policies and the boundary
pnpm infra:deployer:apply
```

### 3) Migrate deployer state to S3

Create `infrastructure/deployer/backend.tf` (same bucket as bootstrap):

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
cd infrastructure/deployer
terraform init -migrate-state
cd ../..
```

### 4) GitHub

1. Create the `development` Environment (required reviewers only if you want an approval gate).
2. Add repository variables from deployer outputs:

```sh
cd infrastructure/deployer
terraform output terraform_role_arn
terraform output plan_role_arn
cd ../..
```


| GitHub variable | Value |
| --- | --- |
| `AWS_REGION` | `us-west-2` |
| `AWS_ROLE_ARN_TERRAFORM` | `terraform_role_arn` output |
| `AWS_ROLE_ARN_PLAN` | `plan_role_arn` output |

## Current state

Bootstrap and deployer roots are in place (local state until you migrate). The environment root is still a provider + variables scaffold. Next: modules for network, Aurora Serverless v2, and a standard ECS API (private subnets, our own ALB). No Express Mode. No DynamoDB lock table — remote state uses S3 native lockfiles.
