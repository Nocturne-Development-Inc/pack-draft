#!/usr/bin/env bash
# Plan the local-only deployer root (OIDC, boundary, GHA roles).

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

echo "==> terraform plan (deployer)"
terraform plan -input=false -out="${PLAN_FILE}"

echo "Wrote plan: $(pwd)/${PLAN_FILE}"
