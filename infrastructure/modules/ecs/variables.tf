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

variable "vpc_id" {
  description = "VPC ID for the ALB and target group."
  type        = string
}

variable "public_subnet_ids" {
  description = "Public subnet IDs for the ALB (at least two AZs)."
  type        = list(string)
}

variable "private_subnet_ids" {
  description = "Private subnet IDs for ECS tasks (at least two AZs)."
  type        = list(string)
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

variable "ecr_repository_arn" {
  description = "ECR repository ARN for the GitHub deploy role push permissions."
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
  sensitive   = true
}

variable "github_repository" {
  description = "GitHub repo in owner/name form for the deploy role OIDC trust."
  type        = string
}

variable "oidc_provider_arn" {
  description = "ARN of the GitHub Actions OIDC provider."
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

variable "api_desired_count" {
  description = "Desired number of ECS tasks. Use 0 until a real image exists."
  type        = number
  default     = 0

  validation {
    condition     = var.api_desired_count >= 0
    error_message = "api_desired_count must be >= 0."
  }
}

variable "api_min_capacity" {
  description = "Application Auto Scaling minimum capacity when api_desired_count > 0."
  type        = number
  default     = 1

  validation {
    condition     = var.api_min_capacity >= 0
    error_message = "api_min_capacity must be >= 0."
  }
}

variable "api_max_capacity" {
  description = "Application Auto Scaling maximum capacity when api_desired_count > 0."
  type        = number
  default     = 2

  validation {
    condition     = var.api_max_capacity >= 1
    error_message = "api_max_capacity must be >= 1."
  }
}

variable "container_port" {
  description = "Container and target-group port."
  type        = number
  default     = 3000
}

variable "cpu" {
  description = "Fargate task CPU units (1024 = 1 vCPU)."
  type        = number
  default     = 512
}

variable "memory" {
  description = "Fargate task memory in MiB."
  type        = number
  default     = 1024
}

variable "log_retention_days" {
  description = "Days to keep API container logs."
  type        = number
  default     = 7

  validation {
    condition     = contains([1, 3, 5, 7, 14, 30, 60, 90, 120, 150, 180, 365], var.log_retention_days)
    error_message = "log_retention_days must be a retention value CloudWatch Logs accepts."
  }
}

variable "health_check_path" {
  description = "ALB target-group health check path."
  type        = string
  default     = "/health"
}

variable "deregistration_delay" {
  description = "Target-group deregistration delay in seconds."
  type        = number
  default     = 30
}

variable "health_check_grace_period_seconds" {
  description = "Seconds the service ignores failing ALB health checks after a task starts."
  type        = number
  default     = 60
}

variable "cpu_target_value" {
  description = "Target CPU utilization percent for autoscaling."
  type        = number
  default     = 60
}
