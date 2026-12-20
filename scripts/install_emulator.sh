#!/usr/bin/env bash
# Installs a pinned AWS Emulator release into a per-version cache and prints
# the path of its binary. No root needed: AWS publishes the binary only in
# .deb/.rpm packages whose install script just links it into /usr/bin, so
# extracting the package is equivalent.
#
#   scripts/install_emulator.sh             # the version in scripts/aws_emulator_version
#   scripts/install_emulator.sh 1.0.1340    # a given version
#   scripts/install_emulator.sh --latest    # print the newest published version
#
# The package's AWS signature is checked before extraction. Cache:
# $AWS_EMULATOR_CACHE, else ${XDG_CACHE_HOME:-~/.cache}/aws-emulator (~1.4 GB
# per release). The version is pinned because releases change behaviour often.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
BASE="https://downloads.aws.com/aws-emulator/packages/aws-emulator/LTS"
# The key AWS signs the packages with ("SSM Publishing"), per
# https://docs.aws.amazon.com/emulator/latest/userguide/getting-started-linux.html
FINGERPRINT="98BCF336A3BE53B734E967C52E5BF49BD940F624"

if [ "${1:-}" = --latest ]; then
  # versions.json spells the package revision as a fourth number
  # (1.0.1340.1 is aws-emulator_1.0.1340-1).
  curl -fsSL "$BASE/versions.json" | grep -oE '"version": *"[0-9.]+"' | grep -oE '[0-9]+(\.[0-9]+)+' |
    sed -E 's/\.[0-9]+$//' | sort -t. -k1,1n -k2,2n -k3,3n | tail -1
  exit 0
fi

VERSION="${1:-$(tr -d '[:space:]' < "$ROOT/scripts/aws_emulator_version")}"
case "$(uname -m)" in
  x86_64) ARCH=amd64 ;;
  aarch64 | arm64) ARCH=arm64 ;;
  *) echo "ERROR: AWS Emulator has no Linux package for $(uname -m)" >&2; exit 2 ;;
esac
CACHE="${AWS_EMULATOR_CACHE:-${XDG_CACHE_HOME:-$HOME/.cache}/aws-emulator}"
DEST="$CACHE/$VERSION"
BIN="$DEST/opt/aws-emulator/bin/aws-emulator"
if [ -x "$BIN" ]; then
  echo "$BIN"
  exit 0
fi

WORK="$(mktemp -d)"
trap 'rm -rf "${WORK:?}"' EXIT
PACKAGE="aws-emulator_${VERSION}-1_${ARCH}.deb"
echo "==> Downloading AWS Emulator $VERSION ($PACKAGE)" >&2
curl -fsSL -o "$WORK/$PACKAGE" "$BASE/$PACKAGE"
curl -fsSL -o "$WORK/$PACKAGE.sig" "$BASE/$PACKAGE.sig"
curl -fsSL -o "$WORK/key.asc" https://downloads.aws.com/keys/gpg/current.asc

# A throwaway keyring: the check doesn't touch the user's own.
export GNUPGHOME="$WORK/gnupg"
mkdir -m 700 "$GNUPGHOME"
gpg --quiet --import "$WORK/key.asc" 2> /dev/null
# VALIDSIG ends with the primary key's fingerprint, the one AWS publishes.
gpg --batch --status-fd 1 --verify "$WORK/$PACKAGE.sig" "$WORK/$PACKAGE" 2> /dev/null |
  grep -qE "^\[GNUPG:\] VALIDSIG .* $FINGERPRINT\$" || {
  echo "ERROR: $PACKAGE isn't signed by the AWS key $FINGERPRINT; not installing it" >&2
  exit 1
}

echo "==> Signature verified; extracting into $DEST" >&2
mkdir -p "$WORK/deb" "$WORK/root"
(cd "$WORK/deb" && ar x "$WORK/$PACKAGE")
tar -xf "$WORK/deb"/data.tar.* -C "$WORK/root"
[ -x "$WORK/root/opt/aws-emulator/bin/aws-emulator" ] || { echo "ERROR: no binary in $PACKAGE" >&2; exit 1; }
mkdir -p "$CACHE"
rm -rf "${DEST:?}"
mv "$WORK/root" "$DEST"
echo "$BIN"
