#!/usr/bin/env bash
# Clone the four Skein repositories if they are missing, then run uv sync in each.
set -euo pipefail
cd "$(dirname "$0")"

clone() {
  local dir="$1" url="$2"
  if [ -d "$dir/.git" ]; then
    echo "$dir: present"
  else
    git clone "$url" "$dir"
  fi
}

clone Core https://github.com/iRavenIO/Skein.git
clone Drivers https://github.com/iRavenIO/skein-drivers.git
clone Steps https://github.com/iRavenIO/skein-steps.git
clone Tools https://github.com/iRavenIO/skein-tools.git

for dir in Core Drivers Steps Tools; do
  if [ -f "$dir/pyproject.toml" ]; then
    echo "== uv sync in $dir"
    (cd "$dir" && uv sync --all-extras)
  else
    echo "== $dir: no pyproject.toml, skipped"
  fi
done
