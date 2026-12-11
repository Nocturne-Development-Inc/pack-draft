#!/usr/bin/env bash
# Format Auth0 Terraform files under infrastructure/auth0 and infrastructure/modules/auth0.

set -euo pipefail
# shellcheck source=_lib.sh
source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/_lib.sh"

require_terraform
terraform fmt -recursive "${INFRA_ROOT}/auth0" "${INFRA_ROOT}/modules/auth0"
echo "terraform auth0 fmt: ok"
