module "ecr" {
  source = "../../modules/ecr"

  project_name      = var.project_name
  environment       = var.environment
  protect_resources = var.protect_resources
}
