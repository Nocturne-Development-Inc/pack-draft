locals {
  lambdas = {
    migrate = {
      timeout     = 120
      memory_size = 512
      secret_arns = [module.database.master_user_secret_arn]
      environment_variables = {
        NODE_ENV      = "production"
        DB_HOST       = module.database.endpoint
        DB_PORT       = tostring(module.database.port)
        DB_NAME       = module.database.database_name
        DB_USER       = module.database.master_username
        DB_SECRET_ARN = module.database.master_user_secret_arn
      }
    }
  }

  # Functions are only created once an image tag is set (Lambda must pull at create).
  lambdas_with_images = {
    for name, cfg in local.lambdas : name => cfg
    if contains(keys(var.lambda_image_tags), name)
  }
}

module "lambda_ecr" {
  source   = "../../modules/ecr"
  for_each = local.lambdas

  project_name           = var.project_name
  environment            = var.environment
  protect_resources      = var.protect_resources
  repository_name_suffix = each.key
}

module "lambda" {
  source   = "../../modules/lambda"
  for_each = local.lambdas_with_images

  project_name             = var.project_name
  environment              = var.environment
  function_name            = each.key
  ecr_repository_url       = module.lambda_ecr[each.key].repository_url
  ecr_repository_arn       = module.lambda_ecr[each.key].repository_arn
  image_tag                = var.lambda_image_tags[each.key]
  subnet_ids               = module.network.private_subnet_ids
  security_group_ids       = [aws_security_group.lambda.id]
  timeout                  = each.value.timeout
  memory_size              = each.value.memory_size
  environment_variables    = each.value.environment_variables
  secret_arns              = each.value.secret_arns
  iam_role_path            = local.iam_role_path
  permissions_boundary_arn = local.permissions_boundary_arn
  log_retention_days       = var.log_retention_days
}
