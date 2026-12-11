#!/usr/bin/env bash
# Build a Terraform plan for the selected Auth0 environment.

set -euo pipefail
# shellcheck source=_lib.sh
source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/_lib.sh"

if [[ "$(tf_env_name)" != "development" ]]; then
  echo "Refusing plan for stub environment TF_ENV=$(tf_env_name). Only validate (-backend=false) is supported." >&2
  exit 1
fi

load_env
load_auth0_env
require_terraform
cd_auth0_env

PLAN_FILE="${PLAN_FILE:-tfplan}"

echo "==> terraform init (auth0)"
terraform init -input=false

echo "==> terraform plan (auth0)"
terraform plan -input=false -out="${PLAN_FILE}"

echo "Wrote plan: $(pwd)/${PLAN_FILE}"
