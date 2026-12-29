#!/usr/bin/env bash
# Runs one group of the spec suite, the way CI does. `crystal spec` runs all
# of it at once, but building that takes more memory than a CI runner has.
#
#   scripts/run_specs.sh codegen    # spec/codegen
#   scripts/run_specs.sh fixtures   # spec/protocol_tests, spec/endpoint_tests
#   scripts/run_specs.sh runtime    # everything else
#   scripts/run_specs.sh all        # the three groups in turn
#
# spec/integration needs an emulator: scripts/emulator_test.sh.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

run() {
  echo "==> crystal spec $*"
  crystal spec "$@"
}

group="${1:?usage: $0 codegen|fixtures|runtime|all}"
case "$group" in
  codegen)
    run spec/codegen
    ;;
  fixtures)
    run spec/protocol_tests spec/endpoint_tests
    ;;
  runtime)
    # Every directory and top-level spec not covered elsewhere, so a new one
    # is picked up without editing this script.
    mapfile -t rest < <(find spec -mindepth 1 -maxdepth 1 \
      \( -type d ! -name codegen ! -name protocol_tests ! -name endpoint_tests ! -name integration ! -name fixtures \
      -o -name '*_spec.cr' \) | sort)
    run "${rest[@]}"
    ;;
  all)
    "$0" codegen
    "$0" fixtures
    "$0" runtime
    ;;
  *)
    echo "unknown group: $group (codegen, fixtures, runtime, all)" >&2
    exit 2
    ;;
esac
