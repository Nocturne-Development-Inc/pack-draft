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

