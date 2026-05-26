#!/usr/bin/env bash
set -eu

usage() {
  cat <<'USAGE'
Usage: package-skill.sh [--source PATH] [--output PATH]

Builds a clean prompt-optimizer.skill archive containing only the files needed
to install and use the skill.

Options:
  --source PATH   Skill source directory (default: parent of this script)
  --output PATH   Output archive path (default: SOURCE/prompt-optimizer.skill)
  -h, --help      Show this help
USAGE
}

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
SOURCE="$(cd "$SCRIPT_DIR/.." && pwd -P)"
OUTPUT=""

while [ "$#" -gt 0 ]; do
  case "$1" in
    --source)
      [ "$#" -ge 2 ] || { usage >&2; exit 2; }
      SOURCE="$(cd "$2" && pwd -P)"
      shift 2
      ;;
    --output)
      [ "$#" -ge 2 ] || { usage >&2; exit 2; }
      OUTPUT="$2"
      shift 2
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Unknown argument: $1" >&2
      usage >&2
      exit 2
      ;;
  esac
done

if [ -z "$OUTPUT" ]; then
  OUTPUT="$SOURCE/prompt-optimizer.skill"
fi

OUTPUT_DIR="$(dirname "$OUTPUT")"
OUTPUT_NAME="$(basename "$OUTPUT")"
mkdir -p "$OUTPUT_DIR"
OUTPUT_DIR="$(cd "$OUTPUT_DIR" && pwd -P)"
OUTPUT="$OUTPUT_DIR/$OUTPUT_NAME"

REQUIRED_FILES=(
  "SKILL.md"
  "agents/openai.yaml"
  "agents/claude.yaml"
  "references/framework.md"
  "references/profiles.md"
  "references/claude-adapter.md"
  "references/codex-adapter.md"
  "references/gemini-adapter.md"
  "scripts/install-skill.sh"
)

for rel in "${REQUIRED_FILES[@]}"; do
  if [ ! -f "$SOURCE/$rel" ]; then
    echo "Missing source file: $SOURCE/$rel" >&2
    exit 2
  fi
done

if ! command -v zip >/dev/null 2>&1; then
  echo "zip is required to build the .skill archive" >&2
  exit 2
fi

TMP_ROOT="${TMPDIR:-/tmp}/prompt-optimizer-package.$$"
PKG="$TMP_ROOT/prompt-optimizer"
cleanup() {
  rm -rf "$TMP_ROOT"
}
trap cleanup EXIT

mkdir -p "$PKG"
for rel in "${REQUIRED_FILES[@]}"; do
  mkdir -p "$PKG/$(dirname "$rel")"
  cp -p "$SOURCE/$rel" "$PKG/$rel"
done

(
  cd "$TMP_ROOT"
  zip -qr "$TMP_ROOT/$OUTPUT_NAME" prompt-optimizer
)
mv "$TMP_ROOT/$OUTPUT_NAME" "$OUTPUT"

echo "packaged: $OUTPUT"
