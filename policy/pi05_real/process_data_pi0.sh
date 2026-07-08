#!/bin/bash
set -euo pipefail

if [ "$#" -ne 3 ]; then
    echo "Usage: bash process_data_pi0.sh <task_name> <setting> <expert_data_num>"
    exit 1
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "${SCRIPT_DIR}"

task_name=${1}
setting=${2}
expert_data_num=${3}

uv run python scripts/process_data.py "${task_name}" "${setting}" "${expert_data_num}"
