variable "project_name" {
  description = "Short name used in resource tags and name prefixes."
  type        = string
  default     = "pack-draft"
}

variable "environment" {
  description = "Environment this root serves. Development only for this root."
  type        = string
  default     = "development"

  validation {
    condition     = var.environment == "development"
    error_message = "environment must be development."
  }
}

variable "aws_region" {
  description = "AWS region for Regional resources (selected Region for this project)."
  type        = string
  default     = "us-west-2"
}

variable "api_domain_name" {
  description = "Public hostname for the API (ACM certificate)."
  type        = string
}

variable "budget_limit_usd" {
  description = "Monthly AWS cost budget in USD."
  type        = number
  default     = 150
}

variable "budget_email" {
  description = "Email for budget alerts at 80% and 100%."
  type        = string
}

variable "vpc_cidr" {
  description = "IPv4 CIDR for the VPC."
  type        = string
  default     = "10.20.0.0/16"
}

variable "endpoint_az_count" {
  description = "Number of Availability Zones that get interface VPC endpoints (1 or 2). Development uses 1 to halve the endpoint cost."
  type        = number
  default     = 1
}

variable "nat_mode" {
  description = "NAT gateway layout: none (no egress), single (one NAT), or per_az (NAT in each AZ)."
  type        = string
  default     = "none"

  validation {
    condition     = contains(["none", "single", "per_az"], var.nat_mode)
    error_message = "nat_mode must be none, single, or per_az."
  }
}

variable "protect_resources" {
  description = "When true, enable deletion protection and require a final snapshot on destroy."
  type        = bool
  default     = false
}

variable "db_min_acu" {
  description = "Minimum Aurora Serverless v2 capacity in ACUs. 0 enables auto-pause."
  type        = number
  default     = 0
}

variable "db_max_acu" {
  description = "Maximum Aurora Serverless v2 capacity in ACUs."
  type        = number
  default     = 1
}

variable "api_desired_count" {
  description = "Desired number of API ECS tasks. Keep 0 until a real image exists."
  type        = number
  default     = 0

  validation {
    condition     = var.api_desired_count >= 0
    error_message = "api_desired_count must be >= 0."
  }
}

variable "api_min_capacity" {
  description = "Application Auto Scaling minimum when api_desired_count > 0."
  type        = number
  default     = 1

  validation {
    condition     = var.api_min_capacity >= 0
    error_message = "api_min_capacity must be >= 0."
  }
}

variable "api_max_capacity" {
  description = "Application Auto Scaling maximum when api_desired_count > 0."
  type        = number
  default     = 2

  validation {
    condition     = var.api_max_capacity >= 1
    error_message = "api_max_capacity must be >= 1."
  }

  validation {
    condition     = var.api_max_capacity >= var.api_min_capacity
    error_message = "api_max_capacity must be >= api_min_capacity."
  }
}

variable "enable_execute_command" {
  description = "Allow ECS Exec (shell into running API tasks). Makes the container root filesystem writable. Keep false outside development."
  type        = bool
  default     = false
}

variable "container_insights" {
  description = "ECS Container Insights: disabled, enabled, or enhanced. Collects per-cluster, service, and task CPU, memory, network, and storage metrics in CloudWatch. Billed as custom metrics and log ingestion, so disabled saves cost in development."
  type        = string
  default     = "enabled"

  validation {
    condition     = contains(["disabled", "enabled", "enhanced"], var.container_insights)
    error_message = "container_insights must be disabled, enabled, or enhanced."
  }
}

variable "log_retention_days" {
  description = "Days to keep API container logs in CloudWatch. Use a short value in development and a longer one in production."
  type        = number
  default     = 7

  validation {
    condition     = contains([1, 3, 5, 7, 14, 30, 60, 90, 120, 150, 180, 365], var.log_retention_days)
    error_message = "log_retention_days must be a retention value CloudWatch Logs accepts."
  }
}

variable "lambda_image_tags" {
  description = "Map of lambda name to ECR image tag. Functions are created only for keys present here. CI sets this via TF_VAR after images are pushed; image_uri is ignored after create."
  type        = map(string)
  default     = {}
}

variable "auth0_issuer" {
  description = "Auth0 issuer URL for the API (AUTH0_ISSUER). Leave blank until the Auth0 root has applied."
  type        = string
  default     = ""
}

variable "auth0_audience" {
  description = "Auth0 API audience (AUTH0_AUDIENCE). Leave blank until the Auth0 root has applied."
  type        = string
  default     = ""
}

variable "auth0_claims_namespace" {
  description = "Custom claims namespace for Auth0 Actions (AUTH0_CLAIMS_NAMESPACE). Must end with /."
  type        = string
  default     = ""
}

variable "auth0_management_domain" {
  description = "Auth0 tenant domain for the Management API (AUTH0_MANAGEMENT_DOMAIN). Leave blank until the Auth0 root has applied."
  type        = string
  default     = ""
}

variable "admin_emails" {
  description = "Comma-separated admin emails (ADMIN_EMAILS). Leave blank until known."
  type        = string
  default     = ""
}

variable "posthog_host" {
  description = "PostHog ingest host (POSTHOG_HOST), for example https://us.i.posthog.com. Leave blank until PostHog is set up."
  type        = string
  default     = ""
}

