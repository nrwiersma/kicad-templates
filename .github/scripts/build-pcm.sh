#!/usr/bin/env bash
# Builds the PCM package zip and regenerates packages.json and repository.json.
#
# Usage: build-pcm.sh <version> <owner/repo> <pcm-dir>
#
# <pcm-dir> is a checkout of the branch that serves the repository files. Existing
# versions in its packages.json are kept so older releases stay installable.
set -euo pipefail

version="${1:?version required}"
repo="${2:?owner/repo required}"
pcm_dir="${3:?pcm dir required}"

zip_name="kicad-templates-${version}.zip"
stage="$(mktemp -d)"
out="$(mktemp -d)"

cp -R templates "$stage/templates"
find "$stage" -name '.DS_Store' -delete

jq --arg v "$version" '.versions |= map(.version = $v) | .versions |= [.[0]]' \
  metadata.json > "$stage/metadata.json"

(cd "$stage" && zip -qrX "$out/$zip_name" metadata.json templates)

download_sha256="$(shasum -a 256 "$out/$zip_name" | cut -d' ' -f1)"
download_size="$(wc -c < "$out/$zip_name" | tr -d ' ')"
install_size="$(find "$stage" -type f -exec wc -c {} + | awk '$2 == "total" {s = $1} END {print s}')"
download_url="https://github.com/${repo}/releases/download/v${version}/${zip_name}"

new_version="$(jq -c --arg url "$download_url" --arg sha "$download_sha256" \
  --argjson dsize "$download_size" --argjson isize "$install_size" \
  '.versions[0] + {download_url: $url, download_sha256: $sha, download_size: $dsize, install_size: $isize}' \
  "$stage/metadata.json")"

old_versions='[]'
if [ -f "$pcm_dir/packages.json" ]; then
  old_versions="$(jq -c --arg v "$version" '.packages[0].versions // [] | map(select(.version != $v))' "$pcm_dir/packages.json")"
fi

jq --argjson nv "$new_version" --argjson old "$old_versions" \
  '{packages: [.versions = ([$nv] + $old)]}' \
  "$stage/metadata.json" > "$pcm_dir/packages.json"

packages_sha256="$(shasum -a 256 "$pcm_dir/packages.json" | cut -d' ' -f1)"
now_epoch="$(date -u +%s)"
now_utc="$(date -u '+%Y-%m-%d %H:%M:%S')"
raw="https://raw.githubusercontent.com/${repo}/pcm"

jq -n --arg url "${raw}/packages.json" --arg sha "$packages_sha256" \
  --argjson ts "$now_epoch" --arg utc "$now_utc" --arg repo "$repo" \
  '{
    "$schema": "https://gitlab.com/kicad/code/kicad/-/raw/master/kicad/pcm/schemas/pcm.v1.schema.json#/definitions/Repository",
    name: "nrwiersma KiCad templates",
    maintainer: {name: "Nicholas Wiersma", contact: {github: "https://github.com/nrwiersma"}},
    packages: {url: $url, sha256: $sha, update_timestamp: $ts, update_time_utc: $utc}
  }' > "$pcm_dir/repository.json"

mkdir -p dist
cp "$out/$zip_name" "dist/$zip_name"
echo "dist/$zip_name"
