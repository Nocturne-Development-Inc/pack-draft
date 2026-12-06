#!/usr/bin/env bash
# Destroy the environments/$TF_ENV stack. Local AWS profile only (not GHA).

set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=_lib.sh
source "${SCRIPT_DIR}/_lib.sh"

load_env
require_terraform
require_aws_cli
refuse_production_destroy
cd_env

PLAN_FILE="${PLAN_FILE:-tfdestroy}"

echo "==> destroy environments/$(tf_env_name)"
confirm_typed_env "Type the environment name to destroy"

echo "==> pre-destroy"
"${SCRIPT_DIR}/pre-destroy.sh"

echo "==> terraform init"
terraform init -input=false

echo "==> terraform plan -destroy"
terraform plan -input=false -destroy -out="${PLAN_FILE}"

echo "==> destroy plan"
terraform show "${PLAN_FILE}"

confirm_typed_env "Type the environment name again to apply the destroy plan"

echo "==> terraform apply ${PLAN_FILE}"
terraform apply -input=false "${PLAN_FILE}"

DOMAIN=""
if [[ -f terraform.tfvars ]]; then
  DOMAIN="$(sed -n 's/^[[:space:]]*api_domain_name[[:space:]]*=[[:space:]]*"\([^"]*\)".*/\1/p' terraform.tfvars | head -n1)"
fi
echo ""
echo "Reminder: delete the ALB CNAME for ${DOMAIN:-the API hostname} at your DNS host."
echo "After a rebuild, point that CNAME at the new alb_dns_name output."
echo ""

echo "==> verify-teardown"
"${SCRIPT_DIR}/verify-teardown.sh"

echo "infra destroy: ok"
