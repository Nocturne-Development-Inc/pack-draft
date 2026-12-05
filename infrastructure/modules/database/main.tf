locals {
  name_prefix            = "${var.project_name}-${var.environment}"
  cluster_identifier     = "${local.name_prefix}-db"
  instance_class         = var.serverless ? "db.serverless" : var.instance_class
  readers                = { for i in range(var.reader_count) : tostring(i) => i }
  parameter_group_family = "aurora-postgresql${split(".", var.engine_version)[0]}"
  performance_insights_retention_period = (
    var.performance_insights_enabled ? var.performance_insights_retention_period : null
  )
}

resource "aws_cloudwatch_log_group" "db" {
  for_each = toset(var.cloudwatch_logs_exports)

  name              = "/aws/rds/cluster/${local.cluster_identifier}/${each.value}"
  retention_in_days = var.log_retention_days

  tags = {
    Name = "${local.cluster_identifier}-${each.value}"
  }
}

resource "aws_rds_cluster_parameter_group" "db" {
  name   = "${local.cluster_identifier}-${local.parameter_group_family}"
  family = local.parameter_group_family

  parameter {
    name  = "rds.force_ssl"
    value = "1"
  }

  tags = {
    Name = "${local.cluster_identifier}-${local.parameter_group_family}"
  }

  lifecycle {
    create_before_destroy = true
  }
}

resource "aws_db_subnet_group" "db" {
  name       = "${local.name_prefix}-db"
  subnet_ids = var.isolated_subnet_ids

  tags = {
    Name = "${local.name_prefix}-db"
  }
}

resource "aws_rds_cluster" "main" {
  cluster_identifier = local.cluster_identifier
  engine             = "aurora-postgresql"
  engine_version     = var.engine_version
  database_name      = var.database_name
  master_username    = var.master_username
  port               = var.port

  manage_master_user_password         = true
  master_user_secret_kms_key_id       = var.master_user_secret_kms_key_id
  storage_encrypted                   = true
  kms_key_id                          = var.kms_key_id
  iam_database_authentication_enabled = var.iam_database_authentication_enabled
  enabled_cloudwatch_logs_exports     = var.cloudwatch_logs_exports

  backup_retention_period      = var.backup_retention_period
  preferred_backup_window      = var.preferred_backup_window
  preferred_maintenance_window = var.preferred_maintenance_window
  copy_tags_to_snapshot        = var.copy_tags_to_snapshot
  delete_automated_backups     = var.delete_automated_backups
  deletion_protection          = var.protect_resources
  skip_final_snapshot          = !var.protect_resources
  final_snapshot_identifier    = var.protect_resources ? coalesce(var.final_snapshot_identifier, "${local.cluster_identifier}-final") : null

  db_subnet_group_name            = aws_db_subnet_group.db.name
  db_cluster_parameter_group_name = aws_rds_cluster_parameter_group.db.name
  vpc_security_group_ids          = [aws_security_group.database.id]

  dynamic "serverlessv2_scaling_configuration" {
    for_each = var.serverless ? [1] : []
    content {
      min_capacity             = var.min_acu
      max_capacity             = var.max_acu
      seconds_until_auto_pause = var.min_acu == 0 ? var.seconds_until_auto_pause : null
    }
  }

  tags = {
    Name = "${local.name_prefix}-db"
  }

  depends_on = [aws_cloudwatch_log_group.db]

  lifecycle {
    ignore_changes = [
      master_username,
    ]
  }
}

resource "aws_rds_cluster_instance" "writer" {
  identifier         = "${local.name_prefix}-db"
  cluster_identifier = aws_rds_cluster.main.id
  instance_class     = local.instance_class
  engine             = aws_rds_cluster.main.engine
  engine_version     = aws_rds_cluster.main.engine_version

  auto_minor_version_upgrade            = var.auto_minor_version_upgrade
  publicly_accessible                   = false
  performance_insights_enabled          = var.performance_insights_enabled
  performance_insights_retention_period = local.performance_insights_retention_period

  tags = {
    Name = "${local.name_prefix}-db"
  }
}

resource "aws_rds_cluster_instance" "reader" {
  for_each = local.readers

  identifier         = "${local.name_prefix}-db-reader-${each.key}"
  cluster_identifier = aws_rds_cluster.main.id
  instance_class     = local.instance_class
  engine             = aws_rds_cluster.main.engine
  engine_version     = aws_rds_cluster.main.engine_version

  auto_minor_version_upgrade            = var.auto_minor_version_upgrade
  publicly_accessible                   = false
  promotion_tier                        = 1
  performance_insights_enabled          = var.performance_insights_enabled
  performance_insights_retention_period = local.performance_insights_retention_period

  tags = {
    Name = "${local.name_prefix}-db-reader-${each.key}"
  }
}
