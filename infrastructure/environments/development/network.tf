data "aws_caller_identity" "current" {}

data "aws_partition" "current" {}

locals {
  iam_role_path            = "/pack-draft/"
  permissions_boundary_arn = "arn:${data.aws_partition.current.partition}:iam::${data.aws_caller_identity.current.account_id}:policy${local.iam_role_path}${local.name_prefix}-permissions-boundary"
}

module "network" {
  source = "../../modules/network"

  project_name             = var.project_name
  environment              = var.environment
  vpc_cidr                 = var.vpc_cidr
  nat_mode                 = var.nat_mode
  endpoint_az_count        = var.endpoint_az_count
  iam_role_path            = local.iam_role_path
  permissions_boundary_arn = local.permissions_boundary_arn
}
