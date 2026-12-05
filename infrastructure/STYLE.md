# Terraform style guide

Rules for code under `infrastructure/`. Run `pnpm infra:fmt` before opening a PR. `pnpm infra:lint` must pass.

## Layout

| Path | Role |
| --- | --- |
| `bootstrap/<name>/` | Local-only foundations: state bucket for that AWS project |
| `deployer/<name>/` | Local-only GitHub OIDC + elevated GHA terraform/plan roles for that project |
| `environments/<name>/` | Root module for one AWS account / environment (CI may apply) |
| `modules/<name>/` | Shared building blocks called from environments |
| `scripts/` | Lint, format, validate, plan, apply |

In each environment root, keep files small and named by concern:

- `versions.tf` — required Terraform and provider versions
- `providers.tf` — provider blocks and `default_tags`
- `backend.tf` — remote state only
- `variables.tf` — input variables
- `outputs.tf` — outputs
- `main.tf` — composition (module calls and locals)
- `*.tf` — one file per domain when `main.tf` grows (`network.tf`, `database.tf`, `app.tf`)

Do not put resources in `modules/` that only one environment will ever use. Put those in the environment root.

## Formatting

- Indent with two spaces. Never tabs.
- Always run `terraform fmt -recursive`.
- One argument or attribute per line when a block has more than one.
- Put a blank line between top-level blocks. No blank line between a block type and its first argument.

```hcl
resource "aws_security_group" "api" {
  name   = "${local.name_prefix}-api"
  vpc_id = module.network.vpc_id

  tags = {
    Name = "${local.name_prefix}-api"
  }
}
```

## Naming

- Use `snake_case` for every Terraform identifier: resources, data sources, modules, variables, locals, outputs.
- Resource names describe the role, not the type: `aws_s3_bucket.terraform_state`, not `aws_s3_bucket.s3_bucket`.
- Do not use placeholder names (`this`, `resource`, `default`). Prefer the role (`db`, `writer`, `endpoints`) or `main` when it is the primary resource of that kind in the module.
- AWS `Name` tags and physical names use `${var.project_name}-${var.environment}-…` via `local.name_prefix`.
- Module sources are relative paths: `source = "../../modules/network"`.

## Variables and outputs

- Every variable and output has `type` and `description`.
- Prefer explicit types (`string`, `number`, `bool`, `list(string)`, `map(string)`, objects) over `any`.
- Defaults are fine for non-secret, environment-safe values. Secrets never get defaults in `.tf` files.
- Per-root `terraform.tfvars` holds inputs. Use `infrastructure/.env` for AWS profile/region, not Terraform variables.
- Validate enums with a `validation` block when the set is small (`staging` / `production`).
- Mark sensitive outputs with `sensitive = true`.

## Modules

- One concern per module. A module that creates a VPC and an RDS instance is two modules.
- Expose only the outputs callers need. Prefer IDs and ARNs over whole resource objects.
- Pin module versions when the source is a registry or git tag. Relative path modules move with the repo.
- Do not reach into another module’s resources with a remote state data source when you can pass an output.

## Providers and tags

- Set `required_version` and `required_providers` in every root module.
- Configure the AWS provider once per root. Put shared tags in `default_tags`.
- Always include `Project`, `Environment`, and `ManagedBy = "terraform"`.
- Do not hard-code account IDs in modules. Pass them as variables or read them with `data "aws_caller_identity"`.

## State and environments

- Development, staging, and production are separate roots under `environments/`, each in its own AWS account (ADR-002). The first environment is `development`.
- Never share a state file across environments.
- Remote state uses S3 with encryption and `use_lockfile = true` once the bootstrap exists. Do not create a DynamoDB lock table.
- Apply `bootstrap/<name>/` and `deployer/<name>/` only with local credentials and their dedicated `pnpm infra:bootstrap:*` / `infra:deployer:*` scripts (`TF_ENV` picks the folder). CI must never plan or apply them; the elevated GHA roles live in `deployer/<name>/`.
- Plan before apply. Prefer `pnpm infra:plan` then `pnpm infra:apply` with the saved `tfplan`.

## What not to do

- No counted `count` indexes in resource names when `for_each` with a stable key works.
- No inline IAM policy JSON when `aws_iam_policy_document` can build it.
- No hard-coded Availability Zone names when `data "aws_availability_zones"` works.
- No `terraform destroy` against production without an explicit, human-confirmed reason.
