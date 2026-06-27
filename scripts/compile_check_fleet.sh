#!/usr/bin/env bash
# Runs `crystal build --no-codegen` on every service's compile_check file and
# prints a pass/fail summary; failure logs go to /tmp/cc-fleet/.
#
#   scripts/compile_check_fleet.sh             # every service
#   scripts/compile_check_fleet.sh s3 kms      # these, named as in compile_check/
#
# Sequential by default: large services peak at 3-4GB each. `-j N` runs N
# builds in parallel.
set -uo pipefail

PARALLEL=1
while getopts ":j:" opt; do
  case "$opt" in
    j) PARALLEL="$OPTARG" ;;
    *) echo "usage: $0 [-j N] [service...]" >&2; exit 2 ;;
  esac
done
shift $((OPTIND - 1))
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
CHECK_DIR="$ROOT/src/aws-sdk/compile_check"
LOG_DIR="/tmp/cc-fleet"
SUMMARY="$LOG_DIR/summary.txt"

rm -rf "$LOG_DIR"
mkdir -p "$LOG_DIR"
: > "$SUMMARY"

services=()
if [ $# -gt 0 ]; then
  for name in "$@"; do
    [ -f "$CHECK_DIR/$name.cr" ] || { echo "ERROR: no such service: $name" >&2; exit 2; }
    services+=("$CHECK_DIR/$name.cr")
  done
else
  while IFS= read -r f; do
    services+=("$f")
  done < <(ls "$CHECK_DIR"/*.cr | sort)
fi

total=${#services[@]}
echo "==> Compile-checking $total services (parallel=$PARALLEL)"

passed=0
failed=0
total_skipped_ops=0
fail_names=()

check_one() {
  local file="$1"
  local name
  name=$(basename "$file" .cr)
  local log="$LOG_DIR/$name.log"

  # Count SKIPPED markers (indented: they sit inside the module). awk rather
  # than `grep -c`, which exits 1 on zero matches.
  local skipped_ops
  skipped_ops=$(awk '/^[[:space:]]*# SKIPPED:/ {n++} END {print n+0}' "$file")

  if crystal build "$file" --no-codegen --error-trace > "$log" 2>&1; then
    if [ "$skipped_ops" -gt 0 ]; then
      echo "PASS    $name (skipped_ops=$skipped_ops)"
    else
      echo "PASS    $name"
    fi
    rm -f "$log"
    return 0
  else
    echo "FAIL    $name"
    return 1
  fi
}

export -f check_one
export LOG_DIR

start_ts=$(date +%s)
if [ "$PARALLEL" -gt 1 ]; then
  printf '%s\n' "${services[@]}" | xargs -P"$PARALLEL" -I{} bash -c 'check_one "$1"' _ {} | tee -a "$SUMMARY"
else
  for file in "${services[@]}"; do
    result=$(check_one "$file")
    echo "$result"
    echo "$result" >> "$SUMMARY"
  done
fi
while IFS= read -r line; do
  case "$line" in
    PASS*) passed=$((passed + 1))
      if [[ "$line" =~ skipped_ops=([0-9]+) ]]; then
        total_skipped_ops=$((total_skipped_ops + BASH_REMATCH[1]))
      fi
      ;;
    FAIL*) failed=$((failed + 1)); fail_names+=("${line#FAIL    }");;
  esac
done < "$SUMMARY"
end_ts=$(date +%s)
elapsed=$((end_ts - start_ts))

echo
echo "================================================================"
echo "  Total:   $total"
echo "  Passed:  $passed"
echo "  Failed:  $failed"
echo "  Skipped operations: $total_skipped_ops (across all passing services — protocol / codegen gaps)"
echo "  Elapsed: ${elapsed}s"
echo "================================================================"

if [ $failed -gt 0 ]; then
  echo
  echo "Failed services (logs at $LOG_DIR/<name>.log):"
  for n in "${fail_names[@]}"; do
    echo "  $n"
  done
  exit 1
fi
