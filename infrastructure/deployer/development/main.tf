locals {
  name_prefix      = "${var.project_name}-${var.environment}"
  oidc_host        = "token.actions.githubusercontent.com"
  state_bucket_arn = "arn:${data.aws_partition.current.partition}:s3:::${var.state_bucket_name}"
}

data "aws_partition" "current" {}
