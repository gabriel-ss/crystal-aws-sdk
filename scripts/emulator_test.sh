#!/usr/bin/env bash
# Runs spec/integration against a throwaway AWS Emulator
# (https://docs.aws.amazon.com/emulator/), a local HTTPS endpoint that checks
# SigV4 signatures like AWS does. Each run gets its own emulator on a free
# port with a temporary HOME; state is in memory, so every run starts empty.
#
# Usage:
#   scripts/emulator_test.sh                # every integration spec
#   scripts/emulator_test.sh sqs_spec.cr    # one file
#
# Environment:
#   AWS_EMULATOR_VERSION — the emulator version (default: scripts/aws_emulator_version)
#   AWS_EMULATOR         — an emulator binary to use instead, as is
#   STARTUP_TIMEOUT      — seconds to wait for the emulator (default 60)
set -uo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

EMULATOR="${AWS_EMULATOR:-$("$ROOT/scripts/install_emulator.sh" ${AWS_EMULATOR_VERSION:+"$AWS_EMULATOR_VERSION"})}" || exit 2
[ -x "$EMULATOR" ] || { echo "ERROR: $EMULATOR isn't an executable" >&2; exit 2; }
STARTUP_TIMEOUT="${STARTUP_TIMEOUT:-60}"

RUN_DIR="$(mktemp -d)"
LOG="$RUN_DIR/emulator.log"
EMULATOR_PID=""

cleanup() {
  status=$?
  if [ -n "$EMULATOR_PID" ]; then
    kill -TERM "$EMULATOR_PID" 2> /dev/null && wait "$EMULATOR_PID" 2> /dev/null
  fi
  [ "$status" -eq 0 ] || { echo "==> Emulator log: last lines" >&2; tail -20 "$LOG" >&2; }
  rm -rf "${RUN_DIR:?}"
  exit "$status"
}
trap cleanup EXIT INT TERM

echo "==> Starting $("$EMULATOR" -v | head -1) ($EMULATOR)"
HOME="$RUN_DIR" EMULATOR_TELEMETRY=off "$EMULATOR" \
  --telemetry off --port 0 --idle-timeout 3600 > "$LOG" 2> "$RUN_DIR/emulator.err" &
EMULATOR_PID=$!

# The emulator logs a JSON line "emulator server information", carrying the
# port, when it is ready.
ENDPOINT=""
for _ in $(seq "$STARTUP_TIMEOUT"); do
  ENDPOINT="$(grep '"emulator server information"' "$LOG" 2> /dev/null | grep -oE '"endpoint_url":"[^"]+"' | cut -d'"' -f4)"
  [ -n "$ENDPOINT" ] && break
  kill -0 "$EMULATOR_PID" 2> /dev/null || { echo "ERROR: the emulator exited during startup" >&2; exit 1; }
  sleep 1
done
[ -n "$ENDPOINT" ] || { echo "ERROR: the emulator didn't start within ${STARTUP_TIMEOUT}s" >&2; exit 1; }
FILES="$RUN_DIR/.aws/emulator/${ENDPOINT##*:}"
echo "==> Emulator ready at $ENDPOINT"

# Use the run's own credentials; ambient ones sign with keys it rejects.
unset AWS_ACCESS_KEY_ID AWS_SECRET_ACCESS_KEY AWS_SESSION_TOKEN AWS_PROFILE
export AWS_ENDPOINT_URL="$ENDPOINT"
export AWS_SHARED_CREDENTIALS_FILE="$FILES/emulator_credentials"
# The config file's `ca_bundle` trusts the run's self-signed certificate.
export AWS_CONFIG_FILE="$FILES/config"
export AWS_EC2_METADATA_DISABLED=true
export AWS_REGION=us-east-1
export AWS_DEFAULT_REGION=us-east-1
# Gate checked by spec/integration/spec_helper.cr.
export AWS_EMULATOR_TESTING=1

target="spec/integration"
[ $# -gt 0 ] && target="spec/integration/$1"
echo "==> Running $target"
crystal spec "$target" --error-trace
