#!/usr/bin/env sh
set -eu
if command -v mvn >/dev/null 2>&1; then exec mvn "$@"; fi
MAVEN_VERSION=3.9.9
BASE_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
CACHE_DIR="${HOME:-$BASE_DIR}/.minecare-maven/apache-maven-$MAVEN_VERSION"
if [ ! -x "$CACHE_DIR/bin/mvn" ]; then
  mkdir -p "$(dirname "$CACHE_DIR")"
  ARCHIVE="${TMPDIR:-/tmp}/apache-maven-$MAVEN_VERSION-bin.tar.gz"
  URL="https://archive.apache.org/dist/maven/maven-3/$MAVEN_VERSION/binaries/apache-maven-$MAVEN_VERSION-bin.tar.gz"
  if command -v curl >/dev/null 2>&1; then curl -fL "$URL" -o "$ARCHIVE"; elif command -v wget >/dev/null 2>&1; then wget "$URL" -O "$ARCHIVE"; else echo 'Instala Maven o curl/wget para descargarlo.' >&2; exit 1; fi
  tar -xzf "$ARCHIVE" -C "$(dirname "$CACHE_DIR")"
fi
exec "$CACHE_DIR/bin/mvn" "$@"
