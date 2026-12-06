data "aws_caller_identity" "current" {}

data "aws_partition" "current" {}

locals {
  name_prefix              = "${var.project_name}-${var.environment}"
  iam_role_path            = "/pack-draft/"
  permissions_boundary_arn = "arn:${data.aws_partition.current.partition}:iam::${data.aws_caller_identity.current.account_id}:policy${local.iam_role_path}${local.name_prefix}-permissions-boundary"
}
