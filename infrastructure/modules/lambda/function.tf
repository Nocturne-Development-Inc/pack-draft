resource "aws_lambda_function" "main" {
  function_name = local.function_name
  role          = aws_iam_role.execution.arn
  package_type  = "Image"
  image_uri     = "${var.ecr_repository_url}:${var.image_tag}"
  architectures = ["arm64"]
  timeout       = var.timeout
  memory_size   = var.memory_size

  vpc_config {
    subnet_ids         = var.subnet_ids
    security_group_ids = var.security_group_ids
  }

  dynamic "environment" {
    for_each = length(var.environment_variables) > 0 ? [1] : []
    content {
      variables = var.environment_variables
    }
  }

  depends_on = [
    aws_cloudwatch_log_group.main,
    aws_iam_role_policy.execution,
    aws_iam_role_policy_attachment.vpc,
  ]

  tags = {
    Name = local.function_name
  }

  lifecycle {
    ignore_changes = [image_uri]
  }
}
