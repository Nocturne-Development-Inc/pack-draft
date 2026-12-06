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
  db_host                  = module.database.endpoint
  db_port                  = module.database.port
  db_name                  = module.database.database_name
  db_user                  = module.database.master_username
  db_secret_arn            = module.database.master_user_secret_arn
  iam_role_path            = local.iam_role_path
  permissions_boundary_arn = local.permissions_boundary_arn
  protect_resources        = var.protect_resources
  desired_count            = var.api_desired_count
  min_capacity             = var.api_min_capacity
  max_capacity             = var.api_max_capacity
  enable_execute_command   = var.enable_execute_command
  container_insights       = var.container_insights
  log_retention_days       = var.log_retention_days
}
