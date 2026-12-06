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

variable "github_repository" {
  description = "GitHub repository (owner/name) for the API deploy role OIDC trust."
  type        = string
  default     = "Nocturne-Development-Inc/pack-draft"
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
}

