#!/bin/bash
set -euo pipefail

if [ "$#" -ne 2 ]; then
    echo "Usage: bash generate.sh <processed_data_dir> <repo_id>"
    exit 1
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "${SCRIPT_DIR}"

data_dir=${1}
repo_id=${2}

uv run examples/aloha_real/convert_aloha_data_to_lerobot_robotwin.py --raw-dir "${data_dir}" --repo-id "${repo_id}"
