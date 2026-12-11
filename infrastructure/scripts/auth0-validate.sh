#!/usr/bin/env bash
# Init providers (no backend) and validate the selected Auth0 environment.

set -euo pipefail
# shellcheck source=_lib.sh
source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/_lib.sh"

require_terraform
cd_auth0_env

echo "==> terraform init -backend=false (auth0: $(tf_env_name))"
terraform init -backend=false -input=false

echo "==> terraform validate (auth0: $(tf_env_name))"
terraform validate

echo "infra auth0 validate: ok"
