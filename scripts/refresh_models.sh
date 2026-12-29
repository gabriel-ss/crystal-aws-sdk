#!/usr/bin/env bash
# Moves the api-models-aws submodule to the latest upstream commit,
# regenerates the SDK, bumps the patch version and describes the model
# changes. Leaves everything uncommitted for review (the weekly workflow
# commits it to a pull request).
#
#   scripts/refresh_models.sh          # upstream main
#   scripts/refresh_models.sh <ref>    # another upstream ref
#
# Model refreshes are patch releases; see DESIGN.md, "Model refreshes
# and releases".
#
# Writes the release notes to $REFRESH_NOTES, or prints them when it is
# unset. Exits 0 without changing anything when the models are already
# current, and fails when src/ has changes since the last release: a
# refresh would release them without mentioning them.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

MODELS=api-models-aws
REF="${1:-main}"
# Pinned like the emulator: bump deliberately. The checksum is the one
# published next to the release's zip.
SMITHY_VERSION=1.75.1
SMITHY_SHA256=7437633f425fd9801fdfc84e5fe59df2f151a5b2d562de2dc29aae73949f81d0

WORK="$(mktemp -d)"
trap 'rm -rf "${WORK:?}"' EXIT

# The Smithy CLI (with its own Java runtime), cached per version.
smithy_cli() {
  local cache="${XDG_CACHE_HOME:-$HOME/.cache}/smithy-cli/$SMITHY_VERSION"
  local bin="$cache/smithy-cli-linux-x86_64/bin/smithy"
  if [ ! -x "$bin" ]; then
    curl -fsSL -o "$WORK/smithy.zip" \
      "https://github.com/smithy-lang/smithy/releases/download/$SMITHY_VERSION/smithy-cli-linux-x86_64.zip"
    echo "$SMITHY_SHA256  $WORK/smithy.zip" | sha256sum --check --quiet - >&2 || {
      echo "ERROR: the Smithy CLI $SMITHY_VERSION download doesn't match its pinned checksum" >&2
      exit 1
    }
    rm -rf "${cache:?}" && mkdir -p "$cache"
    unzip -q "$WORK/smithy.zip" -d "$cache"
  fi
  echo "$bin"
}

old="$(git -C "$MODELS" rev-parse HEAD)"
git -C "$MODELS" fetch --quiet --depth 1 origin "$REF"
new="$(git -C "$MODELS" rev-parse FETCH_HEAD)"
if [ "$old" = "$new" ]; then
  echo "api-models-aws is already at $new; nothing to do."
  exit 0
fi

current="$(sed -nE 's/^version: *//p' shard.yml)"
tag="refs/tags/v$current"
if ! git rev-parse --quiet --verify "$tag" > /dev/null; then
  # A CI checkout has no tags.
  git fetch --quiet --depth 1 origin "$tag:$tag" 2> /dev/null || {
    echo "ERROR: v$current isn't released yet; release it before refreshing the models" >&2
    exit 1
  }
fi
if ! git diff --quiet "$tag" -- src; then
  echo "ERROR: src/ has changed since v$current:" >&2
  git diff --stat "$tag" -- src | tail -n 20 >&2
  echo "Release those changes as a minor version first; see DESIGN.md." >&2
  exit 1
fi

# Which model files changed, and their previous versions, for the
# compatibility check. Comparing two commits needs only their trees,
# so this works in a shallow checkout.
git -C "$MODELS" diff --name-status --no-renames "$old" "$new" -- models > "$WORK/changes.tsv"
while IFS=$'\t' read -r status path; do
  [ "$status" = A ] && continue
  mkdir -p "$WORK/old/$(dirname "$path")"
  git -C "$MODELS" show "$old:$path" > "$WORK/old/$path"
done < "$WORK/changes.tsv"

git -C "$MODELS" checkout --quiet "$new"
echo "==> api-models-aws ${old:0:7} -> ${new:0:7} ($(wc -l < "$WORK/changes.tsv") model files changed); regenerating"
crystal run src/codegen/generate.cr

echo "==> Checking compatibility with smithy diff"
smithy="$(smithy_cli)"
mkdir -p "$WORK/diff"
while IFS=$'\t' read -r status path; do
  [ "$status" = M ] && [[ "$path" == *.json ]] || continue
  # Exits 1 on findings as well as on failure. A report without the CSV
  # header means the check didn't run.
  report="$WORK/diff/$(basename "$path").csv"
  "$smithy" diff --old "$WORK/old/$path" --new "$MODELS/$path" --allow-unknown-traits \
    --severity ERROR --format csv > "$report" 2> "$report.log" || true
  if ! head -n 1 "$report" | grep -q '^severity,id,'; then
    echo "WARNING: smithy diff produced no report for $path:" >&2
    cat "$report.log" >&2
  fi
done < "$WORK/changes.tsv"

{
  echo "Models: aws/api-models-aws \`${new:0:7}\` ($(git -C "$MODELS" log -1 --format=%cs "$new")), previously \`${old:0:7}\`."
  echo
  crystal run scripts/model_changes.cr -- "$WORK/changes.tsv" "$WORK/old" "$MODELS" "$WORK/diff"
} > "$WORK/notes.md"

IFS=. read -r major minor patch <<< "$current"
version="$major.$minor.$((patch + 1))"
sed -i -E "s/^version: .*/version: $version/" shard.yml
echo "==> Version $current -> $version"
if [ -n "${REFRESH_NOTES:-}" ]; then cp "$WORK/notes.md" "$REFRESH_NOTES"; else cat "$WORK/notes.md"; fi
