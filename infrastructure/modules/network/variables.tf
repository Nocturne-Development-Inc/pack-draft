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

variable "vpc_cidr" {
  description = "IPv4 CIDR for the VPC. Must be a /16: subnets are carved into /24 blocks."
  type        = string
  default     = "10.20.0.0/16"

  validation {
    condition     = can(cidrhost(var.vpc_cidr, 0)) && try(tonumber(split("/", var.vpc_cidr)[1]) == 16, false)
    error_message = "vpc_cidr must be a valid IPv4 CIDR with a /16 prefix."
  }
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

variable "endpoint_az_count" {
  description = "Number of Availability Zones that get interface VPC endpoints (1 or 2). Each endpoint costs about $7 a month per AZ. With 1, tasks in the other AZ reach the endpoints across AZs."
  type        = number
  default     = 2

  validation {
    condition     = contains([1, 2], var.endpoint_az_count)
    error_message = "endpoint_az_count must be 1 or 2."
  }
}

variable "flow_log_retention_days" {
  description = "Days to keep VPC flow logs in CloudWatch Logs."
  type        = number
  default     = 30

  validation {
    condition     = contains([1, 3, 5, 7, 14, 30, 60, 90, 120, 150, 180, 365], var.flow_log_retention_days)
    error_message = "flow_log_retention_days must be a retention value CloudWatch Logs accepts (for example 7, 14, 30, 90)."
  }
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
