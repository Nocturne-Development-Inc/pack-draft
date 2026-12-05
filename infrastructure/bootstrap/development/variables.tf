variable "project_name" {
  description = "Short name used in resource tags and name prefixes."
  type        = string
  default     = "pack-draft"
}

variable "environment" {
  description = "Environment this bootstrap serves. Development only for this root."
  type        = string
  default     = "development"

  validation {
    condition     = var.environment == "development"
    error_message = "bootstrap environment must be development."
  }
}

variable "aws_region" {
  description = "AWS region for Regional resources (selected Region for this project)."
  type        = string
  default     = "us-west-2"
}

variable "aws_account_id" {
  description = "AWS account ID for this project (used in resource names and ARNs)."
  type        = string

  validation {
    condition     = can(regex("^[0-9]{12}$", var.aws_account_id))
    error_message = "aws_account_id must be a 12-digit account ID."
  }
}
