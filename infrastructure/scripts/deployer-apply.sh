#!/usr/bin/env bash
# Apply the local-only deployer root. Never run from CI.

set -euo pipefail
# shellcheck source=_lib.sh
source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/_lib.sh"

load_env
require_terraform
cd_local_root deployer
require_tfvars

PLAN_FILE="${PLAN_FILE:-tfplan}"

echo "==> terraform init (deployer)"
terraform init -input=false

if [[ -f "${PLAN_FILE}" ]]; then
  echo "==> terraform apply ${PLAN_FILE} (deployer)"
  terraform apply -input=false "${PLAN_FILE}"
else
  echo "No ${PLAN_FILE} found; running interactive apply (deployer)."
  terraform apply
fi
