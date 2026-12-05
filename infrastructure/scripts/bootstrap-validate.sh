#!/usr/bin/env bash
# Validate the local-only bootstrap root.

set -euo pipefail
# shellcheck source=_lib.sh
source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/_lib.sh"

load_env
require_terraform
cd_local_root bootstrap

echo "==> terraform init -backend=false (bootstrap)"
terraform init -backend=false -input=false

echo "==> terraform validate (bootstrap)"
terraform validate

echo "infra bootstrap validate: ok"
