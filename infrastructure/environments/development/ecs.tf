data "aws_iam_openid_connect_provider" "github" {
  url = "https://token.actions.githubusercontent.com"
}

module "ecs" {
  source = "../../modules/ecs"

  project_name             = var.project_name
  environment              = var.environment
  vpc_id                   = module.network.vpc_id
  public_subnet_ids        = module.network.public_subnet_ids
  private_subnet_ids       = module.network.private_subnet_ids
  alb_security_group_id    = aws_security_group.alb.id
  task_security_group_id   = aws_security_group.api_task.id
  certificate_arn          = aws_acm_certificate.api.arn
  ecr_repository_url       = module.ecr.repository_url
  ecr_repository_arn       = module.ecr.repository_arn
  db_host                  = module.database.endpoint
  db_port                  = module.database.port
  db_name                  = module.database.database_name
  db_user                  = module.database.master_username
  db_secret_arn            = module.database.master_user_secret_arn
  github_repository        = var.github_repository
  oidc_provider_arn        = data.aws_iam_openid_connect_provider.github.arn
  iam_role_path            = local.iam_role_path
  permissions_boundary_arn = local.permissions_boundary_arn
  protect_resources        = var.protect_resources
  api_desired_count        = var.api_desired_count
  api_min_capacity         = var.api_min_capacity
  api_max_capacity         = var.api_max_capacity
}
