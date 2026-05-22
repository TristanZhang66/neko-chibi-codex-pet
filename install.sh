#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PET_ID="neko-chibi"
DEST_DIR="${HOME}/.codex/pets/${PET_ID}"

mkdir -p "${HOME}/.codex/pets"
rm -rf "${DEST_DIR}"
cp -R "${ROOT_DIR}/${PET_ID}" "${DEST_DIR}"

echo "Installed ${PET_ID} to ${DEST_DIR}"
echo "Open Codex > Settings > Appearance > Pets > Refresh local pets, then choose Neko Chibi."
