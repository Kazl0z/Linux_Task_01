#!/usr/bin/env bash
# Execute only as agent007. Implements the file-operation steps in the lab sheet.
set -euo pipefail

if [[ "$(id -un)" != "agent007" ]]; then
  echo "ERROR: Run this script as agent007, not as root or another account." >&2
  exit 1
fi

mission="/home/agent007/mission"
intel="${mission}/intel"
backup="${mission}/ops/backup"

mkdir -p "${intel}" "${backup}"
cd "${intel}"

touch targets.txt routes.txt keys.txt

# Required listings, each redirected to its own file.
ls > listing1.txt
ls -l > listing2.txt
ls -la > listing3.txt

cp routes.txt "${backup}/"
rm keys.txt

# Owner: read/write; group: read; others: none.
chmod 640 targets.txt
ls -l targets.txt

# Simulate removal and recover the backup copy from intel/.
rm "${backup}/routes.txt"
cp routes.txt "${backup}/"

echo "File-operation steps completed as $(id -un)."
echo "Next: follow the administrator ownership-change stage in docs/runbook.md."
