module "database" {
  source = "../../modules/database"

  project_name        = var.project_name
  environment         = var.environment
  vpc_id              = module.network.vpc_id
  isolated_subnet_ids = module.network.isolated_subnet_ids
  protect_resources   = var.protect_resources
  min_acu             = var.db_min_acu
  max_acu             = var.db_max_acu
  allowed_security_groups = {
    api    = aws_security_group.api_task.id
    lambda = aws_security_group.lambda.id
  }
}
