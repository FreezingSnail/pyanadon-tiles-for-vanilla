#!/usr/bin/env bash
set -euo pipefail

usage() {
  printf 'usage: FACTORIO_BIN=/path/to/factorio FACTORIO_MOD_DIRECTORY=/path/to/mods %s {base|space-age|py|py-space-age}\n' "$0" >&2
}

if [[ $# -ne 1 ]]; then
  usage
  exit 64
fi

profile=$1
case "$profile" in
  base|space-age|py|py-space-age) ;;
  *)
    usage
    exit 64
    ;;
esac

: "${FACTORIO_BIN:?set FACTORIO_BIN to the Factorio executable}"
: "${FACTORIO_MOD_DIRECTORY:?set FACTORIO_MOD_DIRECTORY to the isolated mod directory for the selected profile}"

if [[ ! -x "$FACTORIO_BIN" ]]; then
  printf 'FACTORIO_BIN is not executable: %s\n' "$FACTORIO_BIN" >&2
  exit 66
fi

if [[ ! -f "$FACTORIO_MOD_DIRECTORY/mod-list.json" ]]; then
  printf 'missing mod-list.json in FACTORIO_MOD_DIRECTORY: %s\n' "$FACTORIO_MOD_DIRECTORY" >&2
  exit 66
fi

repository_root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
output_directory="${VALIDATION_OUTPUT_DIRECTORY:-"$repository_root/validation-output"}"
mkdir -p "$output_directory"
save_path="$output_directory/data-stage-$profile-$(date -u +%Y%m%dT%H%M%SZ)-$$.zip"

arguments=(--headless --mod-directory "$FACTORIO_MOD_DIRECTORY")
if [[ -n ${FACTORIO_USER_DATA_DIRECTORY:-} ]]; then
  arguments+=(--user-data-dir "$FACTORIO_USER_DATA_DIRECTORY")
fi

printf 'data-stage profile: %s\n' "$profile"
printf 'mod directory: %s\n' "$FACTORIO_MOD_DIRECTORY"
printf 'save output: %s\n' "$save_path"
"$FACTORIO_BIN" "${arguments[@]}" --create "$save_path"
printf 'data-stage smoke test passed: %s\n' "$profile"
