#!/usr/bin/env bash
# Portable JAR (zip) build for macOS and Linux — matches CI exclusions.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

REPO_NAME="$(basename "$ROOT" | tr '[:upper:]' '[:lower:]')"
if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  SHORT_SHA="$(git rev-parse --short=7 HEAD)"
else
  SHORT_SHA="local"
fi

JAR_NAME="${REPO_NAME}-${SHORT_SHA}.jar"
STABLE_NAME="${REPO_NAME}.jar"

ZIP_EXCLUDES=(
  -x "*.git*"
  -x ".github/*"
  -x "*.pyc"
  -x "__pycache__/*"
  -x "*__pycache__/*"
  -x ".DS_Store"
  -x "*/.DS_Store"
  -x "Docs-Builder/node_modules/*"
  -x "scripts/*.jar"
  -x "*.jar"
)

rm -f "$JAR_NAME" "$STABLE_NAME"
zip -r "$JAR_NAME" . "${ZIP_EXCLUDES[@]}"
zip -r "$STABLE_NAME" . "${ZIP_EXCLUDES[@]}"

echo "Created:"
echo "  $JAR_NAME"
echo "  $STABLE_NAME"