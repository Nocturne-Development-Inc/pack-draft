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

variable "function_name" {
  description = "Short name of the function (for example migrate). Joined with project and environment for the Lambda name."
  type        = string

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]*$", var.function_name))
    error_message = "function_name must be lowercase letters, digits, or hyphens, and start with a letter."
  }
}

variable "ecr_repository_url" {
  description = "ECR repository URL that holds the function image (host/name)."
  type        = string
}

variable "ecr_repository_arn" {
  description = "ECR repository ARN. Used so the execution role can pull the image."
  type        = string
}

variable "image_tag" {
  description = "Image tag to use when Terraform creates the function. CI owns later image updates."
  type        = string
}

variable "subnet_ids" {
  description = "Subnet IDs for the function ENIs (private subnets)."
  type        = list(string)

  validation {
    condition     = length(var.subnet_ids) >= 1
    error_message = "subnet_ids needs at least one subnet."
  }
}

variable "security_group_ids" {
  description = "Security group IDs attached to the function ENIs."
  type        = list(string)

  validation {
    condition     = length(var.security_group_ids) >= 1
    error_message = "security_group_ids needs at least one security group."
  }
}

variable "timeout" {
  description = "Function timeout in seconds."
  type        = number
  default     = 60

  validation {
    condition     = var.timeout >= 1 && var.timeout <= 900
    error_message = "timeout must be between 1 and 900 seconds."
  }
}

variable "memory_size" {
  description = "Function memory in MiB."
  type        = number
  default     = 512

  validation {
    condition     = var.memory_size >= 128 && var.memory_size <= 10240
    error_message = "memory_size must be between 128 and 10240 MiB."
  }
}

variable "environment_variables" {
  description = "Plain environment variables for the function."
  type        = map(string)
  default     = {}
}

variable "secret_arns" {
  description = "Secrets Manager ARNs the function may read (GetSecretValue)."
  type        = list(string)
  default     = []
}

variable "iam_role_path" {
  description = "IAM path for the execution role (for example /pack-draft/)."
  type        = string
}

variable "permissions_boundary_arn" {
  description = "Permissions boundary ARN for the execution role."
  type        = string
}

variable "log_retention_days" {
  description = "Days to keep function logs in CloudWatch."
  type        = number
  default     = 7

  validation {
    condition     = contains([1, 3, 5, 7, 14, 30, 60, 90, 120, 150, 180, 365], var.log_retention_days)
    error_message = "log_retention_days must be a retention value CloudWatch Logs accepts."
  }
}
