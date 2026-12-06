resource "aws_cloudwatch_log_group" "main" {
  name              = "/ecs/${local.name_prefix}/${var.service_name}"
  retention_in_days = var.log_retention_days

  tags = {
    Name = "${local.service_prefix}-logs"
  }
}
