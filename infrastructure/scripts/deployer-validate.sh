#!/usr/bin/env bash
# Validate the local-only deployer root.

set -euo pipefail
# shellcheck source=_lib.sh
source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/_lib.sh"

load_env
require_terraform
cd_local_root deployer

echo "==> terraform init -backend=false (deployer)"
terraform init -backend=false -input=false

echo "==> terraform validate (deployer)"
terraform validate

echo "infra deployer validate: ok"
