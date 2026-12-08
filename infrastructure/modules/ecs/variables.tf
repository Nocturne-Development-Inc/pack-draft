variable "project_name" {
  description = "Short name used in resource tags and name prefixes."
  type        = string
}

variable "environment" {
  description = "Environment name (development, staging, or production)."
  type        = string

  validation {
    condition     = contains(["development", "staging", "production"], var.environment)
    error_message = "environment must be development, staging, or production."
  }
}

variable "service_name" {
  description = "Short name of the workload this module runs (for example api). Used in the container, service, task family, ALB, log group, and role names."
  type        = string
  default     = "api"

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]*$", var.service_name))
    error_message = "service_name must be lowercase letters, digits, or hyphens, and start with a letter."
  }

  validation {
    condition     = length("${var.project_name}-${var.environment}-${var.service_name}") <= 32
    error_message = "project_name, environment, and service_name joined with hyphens must be at most 32 characters (ALB and target group name limit)."
  }
}

variable "vpc_id" {
  description = "VPC ID for the ALB and target group."
  type        = string
}

variable "public_subnet_ids" {
  description = "Public subnet IDs for the ALB (at least two AZs)."
  type        = list(string)

  validation {
    condition     = length(var.public_subnet_ids) >= 2
    error_message = "public_subnet_ids needs at least two subnets (an ALB requires two AZs)."
  }
}

variable "private_subnet_ids" {
  description = "Private subnet IDs for ECS tasks (at least two AZs)."
  type        = list(string)

  validation {
    condition     = length(var.private_subnet_ids) >= 2
    error_message = "private_subnet_ids needs at least two subnets so tasks can spread across AZs."
  }
}

variable "alb_security_group_id" {
  description = "Security group ID attached to the ALB."
  type        = string
}

variable "task_security_group_id" {
  description = "Security group ID attached to ECS tasks."
  type        = string
}

variable "certificate_arn" {
  description = "ACM certificate ARN for the HTTPS listener."
  type        = string
}

variable "ecr_repository_url" {
  description = "ECR repository URL used for the bootstrap image and later deploys."
  type        = string
}

variable "db_host" {
  description = "Database hostname for DB_HOST."
  type        = string
}

variable "db_port" {
  description = "Database port for DB_PORT."
  type        = number
}

variable "db_name" {
  description = "Database name for DB_NAME."
  type        = string
}

variable "db_user" {
  description = "Database username for DB_USER."
  type        = string
}

variable "db_secret_arn" {
  description = "Secrets Manager ARN for the managed master password (JSON key password)."
  type        = string
}

variable "auth0_issuer" {
  description = "Auth0 issuer URL (AUTH0_ISSUER)."
  type        = string
  default     = ""
}

variable "auth0_audience" {
  description = "Auth0 API audience (AUTH0_AUDIENCE)."
  type        = string
  default     = ""
}

variable "auth0_claims_namespace" {
  description = "Auth0 custom claims namespace (AUTH0_CLAIMS_NAMESPACE)."
  type        = string
  default     = ""
}

variable "auth0_management_domain" {
  description = "Auth0 Management API domain (AUTH0_MANAGEMENT_DOMAIN)."
  type        = string
  default     = ""
}

variable "admin_emails" {
  description = "Comma-separated admin emails (ADMIN_EMAILS)."
  type        = string
  default     = ""
}

variable "posthog_host" {
  description = "PostHog ingest host (POSTHOG_HOST)."
  type        = string
  default     = ""
}

variable "auth0_m2m_secret_arn" {
  description = "Secrets Manager ARN for Auth0 M2M credentials (JSON keys client_id and client_secret)."
  type        = string
}

variable "posthog_secret_arn" {
  description = "Secrets Manager ARN for the PostHog API key (plain string)."
  type        = string
}

variable "iam_role_path" {
  description = "IAM path for roles this module creates (for example /pack-draft/)."
  type        = string
  default     = "/"
}

variable "permissions_boundary_arn" {
  description = "Permissions boundary ARN attached to roles this module creates. Null means none."
  type        = string
  default     = null
}

variable "protect_resources" {
  description = "When true, enable ALB deletion protection and refuse force-destroy on the access-log bucket."
  type        = bool
}

variable "desired_count" {
  description = "Desired number of ECS tasks. Use 0 until a real image exists."
  type        = number
  default     = 0

  validation {
    condition     = var.desired_count >= 0
    error_message = "desired_count must be >= 0."
  }
}

variable "min_capacity" {
  description = "Application Auto Scaling minimum capacity when desired_count > 0."
  type        = number
  default     = 1

  validation {
    condition     = var.min_capacity >= 0
    error_message = "min_capacity must be >= 0."
  }
}

variable "max_capacity" {
  description = "Application Auto Scaling maximum capacity when desired_count > 0."
  type        = number
  default     = 2

  validation {
    condition     = var.max_capacity >= 1
    error_message = "max_capacity must be >= 1."
  }

  validation {
    condition     = var.max_capacity >= var.min_capacity
    error_message = "max_capacity must be >= min_capacity."
  }
}

variable "container_port" {
  description = "Container and target-group port."
  type        = number
  default     = 3000

  validation {
    condition     = var.container_port >= 1 && var.container_port <= 65535
    error_message = "container_port must be between 1 and 65535."
  }
}

variable "container_user" {
  description = "User (uid or uid:gid) the container runs as. Must not be root. Must be able to read the image files."
  type        = string
  default     = "1000:1000"

  validation {
    condition     = !contains(["0", "0:0", "root"], var.container_user)
    error_message = "container_user must not be root."
  }
}

variable "enable_execute_command" {
  description = "Allow ECS Exec (shell access into running tasks). Adds the ssmmessages task-role policy and makes the container root filesystem writable, because the SSM agent needs to write to it. Keep false in production."
  type        = bool
  default     = false
}

variable "container_insights" {
  description = <<-EOT
    Container Insights setting for the ECS cluster.
    - disabled: no extra metrics. Lowest cost. You still get the basic ECS CPU and memory service metrics and the awslogs container logs.
    - enabled: collects CPU, memory, network, and storage metrics for the cluster, services, and tasks, and publishes them to CloudWatch under the ECS/ContainerInsights namespace. You pay for those as custom metrics and for the log events that carry them.
    - enhanced: everything in enabled plus more detail down to the container level, at higher cost.
    Use enabled or enhanced in production and consider disabled in development.
  EOT
  type        = string

  validation {
    condition     = contains(["disabled", "enabled", "enhanced"], var.container_insights)
    error_message = "container_insights must be disabled, enabled, or enhanced."
  }
}

variable "cpu" {
  description = "Fargate task CPU units (1024 = 1 vCPU)."
  type        = number
  default     = 512

  validation {
    condition     = contains([256, 512, 1024, 2048, 4096, 8192, 16384], var.cpu)
    error_message = "cpu must be 256, 512, 1024, 2048, 4096, 8192, or 16384."
  }
}

variable "memory" {
  description = "Fargate task memory in MiB. Must be a valid pair with cpu; the task definition checks this at plan time."
  type        = number
  default     = 1024
}

variable "log_retention_days" {
  description = "Days to keep container logs. Set per environment (for example 7 in development, 90 or more in production)."
  type        = number

  validation {
    condition     = contains([1, 3, 5, 7, 14, 30, 60, 90, 120, 150, 180, 365], var.log_retention_days)
    error_message = "log_retention_days must be a retention value CloudWatch Logs accepts."
  }
}

variable "health_check_path" {
  description = "ALB target-group health check path."
  type        = string
  default     = "/health"

  validation {
    condition     = startswith(var.health_check_path, "/")
    error_message = "health_check_path must start with /."
  }
}

variable "deregistration_delay" {
  description = "Target-group deregistration delay in seconds."
  type        = number
  default     = 30

  validation {
    condition     = var.deregistration_delay >= 0 && var.deregistration_delay <= 3600
    error_message = "deregistration_delay must be between 0 and 3600 seconds."
  }
}

variable "health_check_grace_period_seconds" {
  description = "Seconds the service ignores failing ALB health checks after a task starts. Also the start period for the container health check."
  type        = number
  default     = 60

  validation {
    condition     = var.health_check_grace_period_seconds >= 0 && var.health_check_grace_period_seconds <= 300
    error_message = "health_check_grace_period_seconds must be between 0 and 300 (the container health check start period limit)."
  }
}

variable "cpu_target_value" {
  description = "Target CPU utilization percent for autoscaling."
  type        = number
  default     = 60

  validation {
    condition     = var.cpu_target_value > 0 && var.cpu_target_value <= 100
    error_message = "cpu_target_value must be greater than 0 and at most 100."
  }
}
