#!/usr/bin/env sh
set -eu

DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
GRADLE_VERSION="8.12"
GRADLE_DIST_URL="https://services.gradle.org/distributions/gradle-${GRADLE_VERSION}-bin.zip"
CACHE_DIR="${GRADLE_USER_HOME:-$HOME/.gradle}/wrapper/dists/gradle-${GRADLE_VERSION}-bin"

if [ ! -x "$CACHE_DIR/gradle-${GRADLE_VERSION}/bin/gradle" ]; then
    mkdir -p "$CACHE_DIR"
    TMP_ZIP="$CACHE_DIR/gradle-${GRADLE_VERSION}-bin.zip"
    curl -fsSL "$GRADLE_DIST_URL" -o "$TMP_ZIP"
    unzip -q -o "$TMP_ZIP" -d "$CACHE_DIR"
    rm -f "$TMP_ZIP"
    chmod +x "$CACHE_DIR/gradle-${GRADLE_VERSION}/bin/gradle"
fi

exec "$CACHE_DIR/gradle-${GRADLE_VERSION}/bin/gradle" -p "$DIR" "$@"
