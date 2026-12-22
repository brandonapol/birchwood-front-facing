#!/bin/bash
set -euo pipefail

revision=d0ba4c913aa2d49d211751e702b7c3c4ee25402e
checksum=37461c8fb5097d23060f0851465b62de844bf24d50ff4c13eeaed06e6759cbfa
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
