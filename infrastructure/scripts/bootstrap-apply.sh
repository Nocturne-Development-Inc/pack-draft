#!/usr/bin/env bash
# Apply the local-only bootstrap root. Never run from CI.

set -euo pipefail
# shellcheck source=_lib.sh
source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/_lib.sh"

load_env
require_terraform
cd_local_root bootstrap
require_tfvars

PLAN_FILE="${PLAN_FILE:-tfplan}"

echo "==> terraform init (bootstrap)"
terraform init -input=false

if [[ -f "${PLAN_FILE}" ]]; then
  echo "==> terraform apply ${PLAN_FILE} (bootstrap)"
  terraform apply -input=false "${PLAN_FILE}"
else
  echo "No ${PLAN_FILE} found; running interactive apply (bootstrap)."
  terraform apply
fi
