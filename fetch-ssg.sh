#!/bin/bash
set -euo pipefail

revision=UNPINNED
checksum=UNPINNED
target=.rattle-ssg/bin/rattle_ssg

cd "$(dirname "$0")"
mkdir -p "$(dirname "$target")"
download=$(mktemp "$target.XXXXXX")
trap 'rm -f "$download"' EXIT

curl -fsSL --retry 3 -o "$download" \
  "https://raw.githubusercontent.com/brandonapol/rattle-ssg/$revision/bin/rattle_ssg"
echo "$checksum  $download" | sha256sum --check --quiet
chmod +x "$download"
mv "$download" "$target"
