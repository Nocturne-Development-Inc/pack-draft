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
  description = "VPC ID for the database security group."
  type        = string
}

variable "isolated_subnet_ids" {
  description = "Isolated subnet IDs for the DB subnet group (at least two AZs)."
  type        = list(string)
}

variable "protect_resources" {
  description = "When true, enable deletion protection and require a final snapshot on destroy."
  type        = bool
}

variable "serverless" {
  description = "When true, use Aurora Serverless v2 (db.serverless + ACU scaling). When false, use a provisioned instance_class."
  type        = bool
  default     = true
}

variable "instance_class" {
  description = "Provisioned writer (and reader) instance class. Ignored when serverless is true."
  type        = string
  default     = "db.t4g.medium"
}

variable "engine_version" {
  description = "Aurora PostgreSQL engine version. Use the major version (for example 17) so AWS picks the minor version and automatic minor upgrades do not cause drift. Also selects the parameter group family."
  type        = string
  default     = "17"

  validation {
    condition     = can(regex("^[0-9]+(\\.[0-9]+)?$", var.engine_version))
    error_message = "engine_version must be a major version (17) or major.minor (17.4)."
  }
}

variable "port" {
  description = "TCP port the cluster listens on. Also used by the security group rules."
  type        = number
  default     = 5432

  validation {
    condition     = var.port >= 1150 && var.port <= 65535
    error_message = "port must be between 1150 and 65535 (the range Aurora PostgreSQL accepts)."
  }
}

variable "kms_key_id" {
  description = "KMS key ARN for storage encryption. Null uses the AWS-managed aws/rds key. Changing it replaces the cluster."
  type        = string
  default     = null
}

variable "master_user_secret_kms_key_id" {
  description = "KMS key ID or ARN for the managed master password secret. Null uses the AWS-managed aws/secretsmanager key."
  type        = string
  default     = null
}

variable "iam_database_authentication_enabled" {
  description = "Allow IAM roles to log in with short-lived tokens (rds-db:connect). The database user still needs the rds_iam role."
  type        = bool
  default     = true
}

variable "cloudwatch_logs_exports" {
  description = "Log types to send to CloudWatch Logs (for example postgresql). Empty list turns log export off."
  type        = list(string)
  default     = ["postgresql"]
}

variable "log_retention_days" {
  description = "Days to keep exported database logs. Must be a value CloudWatch Logs accepts."
  type        = number
  default     = 30

  validation {
    condition     = contains([1, 3, 5, 7, 14, 30, 60, 90, 120, 150, 180, 365, 400, 545, 731, 1096, 1827, 2192, 2557, 2922, 3288, 3653], var.log_retention_days)
    error_message = "log_retention_days must be a retention value CloudWatch Logs supports (1, 3, 5, 7, 14, 30, 60, 90, ..., 3653)."
  }
}

variable "performance_insights_enabled" {
  description = "Turn on Performance Insights for every instance. The 7-day retention is free."
  type        = bool
  default     = false
}

variable "performance_insights_retention_period" {
  description = "Days to keep Performance Insights data: 7, a multiple of 31 up to 713, or 731. Only used when performance_insights_enabled is true. Anything above 7 is billed."
  type        = number
  default     = 7

  validation {
    condition = (
      var.performance_insights_retention_period == 7 ||
      var.performance_insights_retention_period == 731 ||
      (
        var.performance_insights_retention_period % 31 == 0 &&
        var.performance_insights_retention_period >= 31 &&
        var.performance_insights_retention_period <= 713
      )
    )
    error_message = "performance_insights_retention_period must be 7, 731, or a multiple of 31 between 31 and 713."
  }
}

variable "backup_retention_period" {
  description = "Days to retain automated backups."
  type        = number
  default     = 7

  validation {
    condition     = var.backup_retention_period >= 1 && var.backup_retention_period <= 35
    error_message = "backup_retention_period must be between 1 and 35 days."
  }
}

variable "copy_tags_to_snapshot" {
  description = "Copy the cluster tags to every snapshot (automated, manual, and final)."
  type        = bool
  default     = true
}

variable "delete_automated_backups" {
  description = "Delete automated backups when the cluster is destroyed. Set false to keep them for point-in-time restore until retention expires."
  type        = bool
  default     = true
}

variable "final_snapshot_identifier" {
  description = "Name of the final snapshot taken on destroy when protect_resources is true. Null uses <project>-<environment>-db-final. Change it before recreating an environment, or the name collides with the earlier snapshot."
  type        = string
  default     = null
}

variable "preferred_backup_window" {
  description = "Daily backup window in UTC (hh24:mi-hh24:mi). Null lets AWS pick."
  type        = string
  default     = null
}

variable "preferred_maintenance_window" {
  description = "Weekly maintenance window in UTC (ddd:hh24:mi-ddd:hh24:mi). Null lets AWS pick."
  type        = string
  default     = null
}

variable "auto_minor_version_upgrade" {
  description = "Allow automatic minor engine upgrades during the maintenance window."
  type        = bool
  default     = true
}

variable "reader_count" {
  description = "Number of reader instances (0 = writer only). Use 1 for production failover."
  type        = number
  default     = 0

  validation {
    condition     = var.reader_count >= 0 && var.reader_count <= 15
    error_message = "reader_count must be between 0 and 15."
  }
}

variable "min_acu" {
  description = "Minimum Aurora Serverless v2 capacity in ACUs. Use 0 to enable auto-pause. Ignored when serverless is false."
  type        = number
  default     = 0

  validation {
    condition     = var.min_acu >= 0
    error_message = "min_acu must be 0 or greater."
  }
}

variable "max_acu" {
  description = "Maximum Aurora Serverless v2 capacity in ACUs. Ignored when serverless is false."
  type        = number
  default     = 1

  validation {
    condition     = var.max_acu >= var.min_acu && var.max_acu >= 0.5
    error_message = "max_acu must be at least 0.5 and greater than or equal to min_acu."
  }
}

variable "seconds_until_auto_pause" {
  description = "Idle seconds before Serverless v2 auto-pause when min_acu is 0. Ignored otherwise."
  type        = number
  default     = 300

  validation {
    condition     = var.seconds_until_auto_pause >= 300 && var.seconds_until_auto_pause <= 86400
    error_message = "seconds_until_auto_pause must be between 300 and 86400."
  }
}

variable "allowed_security_groups" {
  description = "Security groups allowed to connect on var.port, as a map of a fixed name to a security group ID, for example { api = module.app.task_security_group_id }. Keys must be known at plan time. IDs may be created in the same apply."
  type        = map(string)
  default     = {}

  validation {
    condition     = alltrue([for id in values(var.allowed_security_groups) : startswith(id, "sg-")])
    error_message = "allowed_security_groups values must be security group IDs that start with sg-. CIDR blocks are not accepted."
  }

  validation {
    condition     = length(distinct(values(var.allowed_security_groups))) == length(var.allowed_security_groups)
    error_message = "allowed_security_groups must not list the same security group under two keys."
  }
}

variable "database_name" {
  description = "Initial database name created in the cluster."
  type        = string
  default     = "pack_draft"
}

variable "master_username" {
  description = "Master username. Password is managed in Secrets Manager."
  type        = string
  default     = "pack_draft"
}
