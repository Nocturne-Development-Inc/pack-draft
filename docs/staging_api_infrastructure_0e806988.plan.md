---
name: Staging API infrastructure
overview: Build the staging network, an Aurora Serverless v2 database set to its smallest size, and a single-task ECS Express Mode API service in us-west-2, as three Terraform modules. Staging stays always on and has no worker yet.
todos:
  - id: prereqs
    content: "User: install Terraform and tflint, aws login, confirm region and account plan state, check spend limit"
    status: pending
  - id: state-bootstrap
    content: Remote state bootstrap (S3 bucket, use_lockfile backend) and switch region default to us-west-2
    status: pending
  - id: mod-network
    content: Write modules/network (VPC, 2 public + 2 isolated subnets, IGW, no NAT) and wire into staging
    status: pending
  - id: mod-database
    content: Write modules/database (Aurora Serverless v2 PG17, 0 to 1 ACU, auto-pause, SG, managed master secret)
    status: pending
  - id: mod-app
    content: Write modules/app (ECR, IAM roles, task SG, log group, Express Mode service gated on api_image) and staging variables/outputs
    status: pending
  - id: api-container
    content: API Dockerfile, pg pool timeout and TLS settings, migrate script (separate PR)
    status: pending
  - id: first-deploy
    content: "First deploy runbook: apply, push arm64 image, apply with image, run migration task, curl /health"
    status: pending
  - id: adr-notes
    content: Add short Aurora Serverless v2 and single-task notes to ADR-002 and ADR-011
    status: pending
isProject: false
---

# Staging API infrastructure (VPC, Aurora Serverless v2, ECS)

## Decisions made so far

- **Region:** `us-west-2`. This matches your CLI profile and the starter-experience region lock. I change the default in `variables.tf` and `.env.example` from `us-east-1`.
- **Always on:** no destroy cycle.
- **Compute:** ECS Express Mode on Fargate ARM64. One task, 0.25 vCPU, 0.5 GB, `min_task_count = 1`, `max_task_count = 1`. I picked Express Mode, public subnets, and no NAT gateway because that is the staging setup ADR-003 describes. Say so if you want a standard ECS service with our own ALB instead.
- **Database:** Aurora Serverless v2 PostgreSQL, one writer instance, no readers, smallest settings. This changes ADR-002, which says "start with RDS". ADR-002 already names Aurora Serverless v2 as an option for staging. I would add a short amendment note to ADR-002 and ADR-011.
- **Out of scope for now:** worker service, Cloudflare, CircleCI OIDC deploy role, WAF, alarms, ElastiCache, SQS, Auth0 and RevenueCat secrets, and the production environment.

## Why Express Mode forces public subnets here

The AWS docs say Express Mode builds an internet-facing ALB when you give it public subnets. With private subnets it builds an internal ALB, which Cloudflare cannot reach. So staging tasks go in public subnets with public IPs. Inbound traffic is limited to the ALB by security group. The database sits in subnets with no internet route. ADR-003 says production uses private subnets, so production will need a standard ECS module with its own ALB. That is a later decision.

```mermaid
flowchart LR
  internet[Internet] --> alb[Express ALB public]
  subgraph vpc [VPC 10.20.0.0/16]
    subgraph pub [Public subnets x2 AZ]
      alb
      task[API task 0.25 vCPU]
    end
    subgraph db [Isolated subnets x2 AZ]
      aurora[Aurora Serverless v2 writer]
    end
  end
  alb --> task
  task -->|5432 from task SG only| aurora
  task --> secrets[Secrets Manager]
  task --> logs[CloudWatch Logs 7 days]
  ecr[ECR repo] --> task
```

## Terraform layout (follows `infrastructure/STYLE.md`)

- `modules/network`
  - One VPC. Two public subnets and two isolated database subnets, spread across two AZs from `data "aws_availability_zones"`.
  - Internet gateway and a public route table. No NAT gateway, so there is no fixed NAT cost.
  - Outputs: VPC ID, public subnet IDs, database subnet IDs.
- `modules/database`
  - `aws_rds_cluster` with `engine = "aurora-postgresql"`, version 17 to match the local `postgres:17` in `docker-compose.yml`. I'll confirm 17.x supports scale to zero in us-west-2.
  - `serverlessv2_scaling_configuration`: `min_capacity = 0`, `max_capacity = 1`, `seconds_until_auto_pause = 300`. The database pauses when idle, so compute costs about $0 while it is asleep. The first connection after a pause takes about 15 seconds.
  - One `aws_rds_cluster_instance` with class `db.serverless`.
  - DB subnet group, security group (port 5432 allowed only from the API task security group), `storage_encrypted = true`, 1-day backup retention, `deletion_protection = false`, `skip_final_snapshot = true`. Staging data can be rebuilt.
  - Master password: `manage_master_user_password = true`, so the password lives in Secrets Manager and not in Terraform state. See open decision 2.
- `modules/app`
  - ECR repository with a lifecycle rule that keeps the last 10 images. Tags are the git SHA, never `latest`.
  - IAM: task execution role, infrastructure role for Express Mode, and a task role. Built with `aws_iam_policy_document`. The execution role may read only the database secret.
  - Security group for tasks. It has no inbound rules and allows all outbound traffic. The database security group refers to it.
  - CloudWatch log group with 7-day retention (ADR-015).
  - `aws_ecs_express_gateway_service`, with `health_check_path = "/health"`, `container_port = 3000`, `cpu_architecture = "ARM64"`, `cpu = 256`, `memory = 512`, `scaling_target` min 1 and max 1, and a 50% CPU target.
  - The service is created only when `api_image` is set. That avoids the chicken-and-egg problem where the service needs an image that is not in ECR yet.
- `environments/staging`
  - `network.tf`, `database.tf`, `app.tf`, and `main.tf` for locals.
  - New variables: `vpc_cidr`, `api_image`, `db_min_acu`, `db_max_acu`. Outputs: ALB URL, ECR URL, database endpoint, secret ARN.
  - Provider version stays `~> 6.73`. I'll check that `aws_ecs_express_gateway_service` exists at that version.

## App-side changes (a separate PR)

Needed before the first real deploy:

- `apps/api/Dockerfile` (`linux/arm64`, pinned Node LTS, multi-stage pnpm build) and `.dockerignore`.
- Pool settings in `apps/api/src/db/index.ts`: `connectionTimeoutMillis` of about 30 seconds to ride out the Aurora resume, small `max`, and TLS for non-local hosts. This also gives idle connections a chance to close, because open pooled connections stop Aurora from pausing.
- A small `migrate.ts` that uses the Drizzle migrator and ships with the image, so migrations run as a one-off ECS task without `drizzle-kit` (ADR-003 and ADR-012).
- If open decision 2 goes with the managed secret, a change to `env.ts` that builds `DATABASE_URL` from host, user, and password.

## Order of work (small PRs, per `git-workflow.mdc`)

1. Prerequisites you run (below).
2. Remote state bootstrap (open decision 1).
3. `modules/network` and staging wiring.
4. `modules/database`.
5. `modules/app` and variables.
6. API Dockerfile, pool settings, migrate script.
7. First deploy runbook, which you run. Apply without `api_image`, then build and push an arm64 image to ECR, then apply with `api_image`, then run the migration task, then `curl <alb-url>/health`.

## Prerequisites you run (I won't install or push anything)

- Install Terraform 1.17.2+ and tflint (`brew install hashicorp/tap/terraform`, `brew install --cask terraform-linters/tap/tflint`). Neither is installed on this machine.
- `aws login` for profile `development-pack-draft`. The session has expired. Set `AWS_PROFILE` and `AWS_REGION=us-west-2` in `infrastructure/.env`.
- Confirm your Region in AWS Settings > View all projects > Overview > Additional Info > Region.
- Run `aws freetier get-account-plan-state --profile development-pack-draft`. If the plan is FREE, Aurora Serverless v2 and ECS Express Mode may not be on the supported-services list. Then check the paid-plan list or upgrade the plan.
- Check the spend limit in AWS Settings > Billing.
- After I write the code, run `pnpm infra:fmt`, `pnpm infra:validate`, and `pnpm infra:plan`. I'm not allowed to run `terraform init` because it downloads providers. You run it and review the plan before any apply.

## Estimated monthly cost (our arithmetic, us-west-2 list prices, unverified)

- ALB and its 2 public IPv4 addresses: about $24. This is the biggest fixed cost, and an ALB cannot scale to zero.
- Fargate task, 0.25 vCPU and 0.5 GB on ARM: about $7.
- Task public IPv4 address: about $3.65.
- Aurora while paused: storage only, about $0.10 per GB-month. While awake it runs between 0.5 and 1 ACU, about $0.06 to $0.12 per hour.
- Secrets Manager (1 secret), ECR, logs: about $1 to $2.
- Total: about $36 to $40 a month plus hours the database is awake. That is below ADR-011's $74 because there is one task, no worker, and a paused database.

## Open decisions (defaults shown, tell me to change any)

1. **Terraform state.** Default: a small `infrastructure/bootstrap/` root creates an S3 bucket with versioning and encryption, then staging uses `backend "s3"` with `use_lockfile = true`. This replaces the DynamoDB lock table in ADR-002. Alternatives: keep local state for now (no setup, but it is lost if your laptop is, and nobody else can plan), or create the bucket by hand with the AWS CLI (no code, but not reproducible).
2. **Database password to the app.** Default: an RDS-managed secret in Secrets Manager, passed to ECS by JSON key, with the app building the URL. This depends on Express Mode accepting the `arn:key::` syntax, which I'd check first. Alternative: Terraform makes a full `DATABASE_URL` secret, so the app needs no change, but the password sits in encrypted Terraform state.
3. **Aurora pause.** Default: pause after 5 minutes idle, 15-second resume. Alternative: `min_capacity = 0.5` so it never pauses (about $43 a month more, no resume delay).
4. **Docs.** Do you want me to update ADR-002 and ADR-011 to say staging uses Aurora Serverless v2 and one task? Default: yes, a short note only.
