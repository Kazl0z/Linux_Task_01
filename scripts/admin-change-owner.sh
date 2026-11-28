#!/usr/bin/env bash
# Run this administrator step only for the explicit ownership-change requirement.
set -euo pipefail

if [[ "$(id -u)" -ne 0 ]]; then
  echo "ERROR: This script must be run as root (for the task's ownership-change step)." >&2
  exit 1
fi

target="/home/agent007/mission/intel/targets.txt"
if [[ ! -f "${target}" ]]; then
  echo "ERROR: ${target} does not exist. Complete the agent007 file operations first." >&2
  exit 1
fi

chown root:root "${target}"
echo "Ownership changed for ${target}. Switch back to agent007 and verify with ls -l."
