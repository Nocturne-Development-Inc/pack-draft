# Terraform modules

Shared modules for development, staging, and production:

| Module     | Owns                                                                                            |
| ---------- | ----------------------------------------------------------------------------------------------- |
| `network`  | VPC, subnets, VPC endpoints, flow logs                                                          |
| `database` | Aurora PostgreSQL, subnet group, parameter group                                                |
| `ecr`      | ECR repository and lifecycle policy                                                             |
| `ecs`      | ECS cluster, ALB and access-log bucket, task/service, task and execution IAM roles, autoscaling |
| `lambda`   | One container-image Lambda (VPC, execution role, log group). Code comes from an ECR repo you pass in. |

Add a module when two environments need the same resource shape. Keep environment-specific values in `environments/<name>/`. Security groups that would create a module cycle (ALB, API task) live in the environment root.

## Tooling (macOS and Windows)

Module `.tf` files are the same on every OS. Install Terraform (and optional tflint) on your machine, then plan/apply from an environment root.

- **macOS:** Homebrew or tfenv — see [infrastructure/README.md](../README.md).
- **Windows:** Chocolatey, Scoop, or a manual zip on `PATH` — see [infrastructure/README.md](../README.md).

Run fmt/lint/plan from the **repo root** (`pnpm infra:*`) on either platform. Shell helpers under `infrastructure/scripts/` are bash; on Windows use Git Bash, WSL, or run `terraform` directly in `environments/<name>/`.
