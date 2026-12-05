#!/usr/bin/env bash
# Plan the local-only bootstrap root (state bucket, cert, budget).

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

echo "==> terraform plan (bootstrap)"
terraform plan -input=false -out="${PLAN_FILE}"

echo "Wrote plan: $(pwd)/${PLAN_FILE}"
