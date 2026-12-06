#!/usr/bin/env bash
# Stop one-off ECS tasks and permanently delete API task-definition revisions
# so terraform destroy does not leave ECS leftovers.

set -euo pipefail
# shellcheck source=_lib.sh
source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/_lib.sh"

load_env
require_aws_cli

CLUSTER="$(name_prefix)"
FAMILY="$(name_prefix)-api"
REGION="${AWS_REGION:-us-west-2}"

echo "==> pre-destroy cluster=${CLUSTER} family=${FAMILY}"

if ! aws ecs describe-clusters --clusters "${CLUSTER}" --region "${REGION}" \
  --query "clusters[?status=='ACTIVE'].clusterName" --output text 2>/dev/null \
  | grep -qx "${CLUSTER}"; then
  echo "Cluster ${CLUSTER} not found or inactive; skipping ECS cleanup."
  exit 0
fi

echo "==> stop running and pending tasks"
for desired in RUNNING PENDING; do
  # shellcheck disable=SC2046
  for arn in $(aws ecs list-tasks --cluster "${CLUSTER}" --region "${REGION}" \
    --desired-status "${desired}" --output text --query 'taskArns[]' 2>/dev/null || true); do
    [[ -z "${arn}" || "${arn}" == "None" ]] && continue
    echo "  stop-task ${arn}"
    aws ecs stop-task --cluster "${CLUSTER}" --task "${arn}" --region "${REGION}" \
      --reason "pre-destroy.sh" >/dev/null || true
  done
done

echo "==> deregister active task definition revisions for ${FAMILY}"
# shellcheck disable=SC2046
for arn in $(aws ecs list-task-definitions --family-prefix "${FAMILY}" --status ACTIVE \
  --region "${REGION}" --output text --query 'taskDefinitionArns[]' 2>/dev/null || true); do
  [[ -z "${arn}" || "${arn}" == "None" ]] && continue
  base="${arn##*/}"
  fam="${base%%:*}"
  [[ "${fam}" == "${FAMILY}" ]] || continue
  echo "  deregister ${arn}"
  aws ecs deregister-task-definition --task-definition "${arn}" --region "${REGION}" >/dev/null || true
done

echo "==> delete inactive task definition revisions for ${FAMILY}"
# Collect ARNs, delete in batches of 10 (API limit).
BATCH=""
COUNT=0
flush_batch() {
  if [[ "${COUNT}" -eq 0 ]]; then
    return
  fi
  # shellcheck disable=SC2086
  echo "  delete-task-definitions (${COUNT})"
  # shellcheck disable=SC2086
  aws ecs delete-task-definitions --task-definitions ${BATCH} --region "${REGION}" >/dev/null || true
  BATCH=""
  COUNT=0
}

# shellcheck disable=SC2046
for arn in $(aws ecs list-task-definitions --family-prefix "${FAMILY}" --status INACTIVE \
  --region "${REGION}" --output text --query 'taskDefinitionArns[]' 2>/dev/null || true); do
  [[ -z "${arn}" || "${arn}" == "None" ]] && continue
  base="${arn##*/}"
  fam="${base%%:*}"
  [[ "${fam}" == "${FAMILY}" ]] || continue
  BATCH="${BATCH} ${arn}"
  COUNT=$((COUNT + 1))
  if [[ "${COUNT}" -eq 10 ]]; then
    flush_batch
  fi
done
flush_batch

echo "pre-destroy: ok"
