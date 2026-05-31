#!/usr/bin/env bash
# Regenerate the vendored Smithy JSON-AST for the published
# `smithy-aws-protocol-tests` services, and for the Smithy RPC v2 CBOR
# services of `smithy-protocol-tests`. Runs the Smithy CLI inside a
# minimal Debian container so contributors don't need Java locally.
# Outputs land alongside this script so `src/codegen/generate.cr` can
# ingest them via its second `PROTOCOL_TESTS_PATH` root.
#
# Usage:
#   vendor/protocol-tests/build.sh [VERSION]
# VERSION defaults to the value below; bump in lockstep with whatever
# Smithy release the upstream `aws/api-models-aws` submodule pins to.
set -euo pipefail

SMITHY_VERSION="${1:-1.71.0}"
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT

echo "==> Downloading Smithy CLI ${SMITHY_VERSION}..."
curl -fsSL -o "$WORK/smithy-cli.zip" \
  "https://github.com/smithy-lang/smithy/releases/download/${SMITHY_VERSION}/smithy-cli-linux-x86_64.zip"
mkdir -p "$WORK/cli" && (cd "$WORK/cli" && unzip -q "$WORK/smithy-cli.zip")

echo "==> Downloading Smithy library JARs..."
for artifact in smithy-aws-protocol-tests smithy-aws-traits smithy-validation-model smithy-protocol-traits smithy-protocol-tests; do
  curl -fsSL -o "$WORK/$artifact.jar" \
    "https://repo1.maven.org/maven2/software/amazon/smithy/${artifact}/${SMITHY_VERSION}/${artifact}-${SMITHY_VERSION}.jar"
done

echo "==> Extracting .smithy IDL files..."
mkdir -p "$WORK/input-tree"
for artifact in smithy-aws-protocol-tests smithy-aws-traits smithy-validation-model smithy-protocol-traits; do
  (cd "$WORK" && mkdir -p extract-$artifact && cd extract-$artifact && unzip -q ../$artifact.jar)
  cp -r "$WORK/extract-$artifact/META-INF/smithy/." "$WORK/input-tree/"
done

# `smithy-protocol-tests` gets a tree of its own: it ships its own
# `shared-types.smithy` and `rpcv2Cbor/` directory, which would
# overwrite the AWS ones.
(cd "$WORK" && mkdir -p extract-smithy-protocol-tests && cd extract-smithy-protocol-tests && unzip -q ../smithy-protocol-tests.jar)
mkdir -p "$WORK/input-tree/smithy-protocol-tests"
cp -r "$WORK/extract-smithy-protocol-tests/META-INF/smithy/." "$WORK/input-tree/smithy-protocol-tests/"

# Codegen builds one service per AST file, so AWS's two RPC v2 CBOR test
# services get a directory each.
for service in query-compatible non-query-compatible; do
  mkdir -p "$WORK/input-tree/rpcv2Cbor-$service"
  cp "$WORK/input-tree/rpcv2Cbor/$service.smithy" "$WORK/input-tree/rpcv2Cbor-$service/"
done

# Local synthetic specs. Anything under this directory ships its IDL
# alongside the upstream protocol-tests JARs so `run_ast` can target
# the same input-tree. Used by the unionstress regression corpus.
if [ -d "$HERE/unionstress" ]; then
  cp -r "$HERE/unionstress" "$WORK/input-tree/"
fi

# event-stream.smithy in restJson1 references `smithy.test#InitialHttpResponse`
# unqualified, which Smithy 1.71 flags as DANGER and aborts `ast` on. The
# event-stream / malformed-validation operations exercise features the
# codegen doesn't model yet (event streams, server-side validation), so
# strip them — main.smithy still references their operations, drop those
# lines too.
mkdir -p "$WORK/input-tree/restJson1-filtered"
cp -r "$WORK/input-tree/restJson1/." "$WORK/input-tree/restJson1-filtered/"
rm -f "$WORK/input-tree/restJson1-filtered/event-stream.smithy"
rm -rf "$WORK/input-tree/restJson1-filtered/validation"
sed -i '/InputStream$\|OutputStream$\|DuplexStream$\|InputStreamWithInitialRequest\|OutputStreamWithInitialResponse\|DuplexStreamWithInitialMessages\|DuplexStreamWithDistinctStreams\|MalformedRequired\|MalformedUniqueItems\|RecursiveStructures\|SensitiveValidation/d' "$WORK/input-tree/restJson1-filtered/main.smithy"

ROOT_FILES=(
  /work/input-tree/aws-config.smithy
  /work/input-tree/shared-types.smithy
  /work/input-tree/aws.protocols.smithy
  /work/input-tree/aws.api.smithy
  /work/input-tree/aws.auth.smithy
  /work/input-tree/aws.customizations.smithy
  /work/input-tree/smithy.framework.validation.smithy
)

# run_ast <input dir under input-tree> <output file> [extra model files...]
run_ast() {
  local proto="$1" out="$2"
  shift 2
  echo "==> Generating $proto -> $out"
  podman run --rm -v "$WORK:/work:Z" docker.io/library/debian:stable-slim \
    /work/cli/smithy-cli-linux-x86_64/bin/smithy ast --allow-unknown-traits \
    "${ROOT_FILES[@]}" "$@" "/work/input-tree/$proto/" \
    > "$HERE/$out"
}

run_ast awsQuery aws-protocoltests-query.json
run_ast ec2Query aws-protocoltests-ec2.json
run_ast awsJson1_0 aws-protocoltests-json10.json
run_ast awsJson1_1 aws-protocoltests-json.json
run_ast restJson1-filtered aws-protocoltests-restjson.json
run_ast restXml aws-protocoltests-restxml.json
# RPC v2 CBOR: the protocol trait is defined in smithy-protocol-traits.
CBOR_TRAITS=/work/input-tree/smithy.protocols.rpcv2.smithy
run_ast rpcv2Cbor-query-compatible aws-protocoltests-rpcv2cbor-query-compatible.json "$CBOR_TRAITS"
run_ast rpcv2Cbor-non-query-compatible aws-protocoltests-rpcv2cbor-non-query-compatible.json "$CBOR_TRAITS"
# rpcv2cbor-overlay/ (written for this repo) gives Smithy's
# protocol-agnostic test service the AWS service and SigV4 traits the
# generator needs.
# Its own root files: AWS's shared-types.smithy defines shapes with the
# same names in another namespace.
cp -r "$HERE/rpcv2cbor-overlay" "$WORK/input-tree/"
echo "==> Generating smithy-protocol-tests/rpcv2Cbor -> smithy-protocoltests-rpcv2cbor.json"
podman run --rm -v "$WORK:/work:Z" docker.io/library/debian:stable-slim \
  /work/cli/smithy-cli-linux-x86_64/bin/smithy ast --allow-unknown-traits \
  /work/input-tree/aws.api.smithy /work/input-tree/aws.auth.smithy \
  /work/input-tree/smithy.framework.validation.smithy "$CBOR_TRAITS" \
  /work/input-tree/smithy-protocol-tests/shared-types.smithy \
  /work/input-tree/rpcv2cbor-overlay/aws-service.smithy \
  /work/input-tree/smithy-protocol-tests/rpcv2Cbor/ \
  > "$HERE/smithy-protocoltests-rpcv2cbor.json"
if [ -d "$WORK/input-tree/unionstress" ]; then
  run_ast unionstress aws-stresstests-union.json
fi

# Refresh the vendored LICENSE / NOTICE from the smithy-aws-protocol-tests
# JAR's META-INF. Apache-2.0 §4(c)/(d) requires retaining the upstream
# copyright + NOTICE content in derivative distributions; keeping these
# copies in sync with the pinned Smithy release means a bump here can't
# silently drift from whatever version this corpus was compiled against.
# Every artifact in the family ships identical LICENSE/NOTICE (all
# published by Amazon), so one source is sufficient.
echo "==> Refreshing LICENSE / NOTICE from JAR META-INF..."
if [ -f "$WORK/extract-smithy-aws-protocol-tests/META-INF/LICENSE" ]; then
  cp "$WORK/extract-smithy-aws-protocol-tests/META-INF/LICENSE" "$HERE/LICENSE"
fi
if [ -f "$WORK/extract-smithy-aws-protocol-tests/META-INF/NOTICE" ]; then
  cp "$WORK/extract-smithy-aws-protocol-tests/META-INF/NOTICE" "$HERE/NOTICE"
fi

echo "==> Done. Generated:"
ls -la "$HERE"/*.json
