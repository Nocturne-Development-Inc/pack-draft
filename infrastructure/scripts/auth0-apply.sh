#!/usr/bin/env bash
# Apply a saved Auth0 Terraform plan (default: tfplan) or run an interactive apply.

set -euo pipefail
# shellcheck source=_lib.sh
source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/_lib.sh"

if [[ "$(tf_env_name)" != "development" ]]; then
  echo "Refusing apply for stub environment TF_ENV=$(tf_env_name). Only validate (-backend=false) is supported." >&2
  exit 1
fi

load_env
load_auth0_env
require_terraform
cd_auth0_env

PLAN_FILE="${PLAN_FILE:-tfplan}"

echo "==> terraform init (auth0)"
terraform init -input=false

if [[ -f "${PLAN_FILE}" ]]; then
  echo "==> terraform apply ${PLAN_FILE} (auth0)"
  terraform apply -input=false "${PLAN_FILE}"
else
  echo "No ${PLAN_FILE} found; running interactive apply."
  terraform apply
fi
