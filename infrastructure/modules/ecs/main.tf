data "aws_caller_identity" "current" {}

data "aws_region" "current" {}

data "aws_partition" "current" {}

locals {
  name_prefix    = "${var.project_name}-${var.environment}"
  service_prefix = "${local.name_prefix}-${var.service_name}"

  fargate_memory_mib = {
    "256"   = [512, 1024, 2048]
    "512"   = range(1024, 4097, 1024)
    "1024"  = range(2048, 8193, 1024)
    "2048"  = range(4096, 16385, 1024)
    "4096"  = range(8192, 30721, 1024)
    "8192"  = range(16384, 60417, 4096)
    "16384" = range(32768, 122881, 8192)
  }
}
