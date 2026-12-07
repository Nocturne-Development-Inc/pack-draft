locals {
  name_prefix      = "${var.project_name}-${var.environment}"
  oidc_host        = "token.actions.githubusercontent.com"
  state_bucket_arn = "arn:${data.aws_partition.current.partition}:s3:::${var.state_bucket_name}"

  github_owner = split("/", var.github_repository)[0]
  github_repo  = split("/", var.github_repository)[1]
  # repos after 2026-07-15 use immutable sub: repo:owner@id/repo@id:environment:name
  oidc_sub = "repo:${local.github_owner}@${var.github_owner_id}/${local.github_repo}@${var.github_repository_id}:environment:${var.environment}"
}

data "aws_partition" "current" {}
