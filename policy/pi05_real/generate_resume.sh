#!/bin/bash
set -euo pipefail

if [ "$#" -lt 2 ]; then
  echo "Usage: bash generate_resume.sh <processed_data_dir> <repo_id> [converter args...]"
  exit 1
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "${SCRIPT_DIR}"

export XDG_CACHE_HOME="${XDG_CACHE_HOME:-${SCRIPT_DIR}/lerobot_data}"

data_dir=${1}
repo_id=${2}
shift 2

uv run examples/aloha_real/convert_aloha_data_to_lerobot_robotwin_resume.py \
  --raw-dir "$data_dir" \
  --repo-id "$repo_id" \
  "$@"
