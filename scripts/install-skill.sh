#!/usr/bin/env bash
set -u

usage() {
  cat <<'USAGE'
Usage: install-skill.sh [--dry-run] [--source PATH] [--target PATH]

Installs the prompt-optimizer skill to Claude, Codex, Agents, and Gemini skill
directories by default. Repeat --target to install to explicit locations only.

Options:
  --dry-run       Show planned actions without writing targets
  --source PATH   Skill source directory (default: parent of this script)
  --target PATH   Target skill directory; repeatable
  -h, --help      Show this help
USAGE
}

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
SOURCE="$(cd "$SCRIPT_DIR/.." && pwd -P)"
DRY_RUN=0
TARGETS=()

while [ "$#" -gt 0 ]; do
  case "$1" in
    --dry-run)
      DRY_RUN=1
      shift
      ;;
    --source)
      [ "$#" -ge 2 ] || { usage >&2; exit 2; }
      SOURCE="$2"
      shift 2
      ;;
    --target)
      [ "$#" -ge 2 ] || { usage >&2; exit 2; }
      TARGETS+=("$2")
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

if [ "${#TARGETS[@]}" -eq 0 ]; then
  TARGETS=(
    "${CLAUDE_HOME:-$HOME/.claude}/skills/prompt-optimizer"
    "${CODEX_HOME:-$HOME/.codex}/skills/prompt-optimizer"
    "${AGENTS_HOME:-$HOME/.agents}/skills/prompt-optimizer"
    "${GEMINI_HOME:-$HOME/.gemini}/skills/prompt-optimizer"
  )
fi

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

TMP_ROOT="${TMPDIR:-/tmp}/prompt-optimizer-install.$$"
PKG="$TMP_ROOT/prompt-optimizer"
cleanup() {
  rm -rf "$TMP_ROOT"
}
trap cleanup EXIT

mkdir -p "$PKG/agents" "$PKG/references" "$PKG/scripts" || exit 3
for rel in "${REQUIRED_FILES[@]}"; do
  mkdir -p "$PKG/$(dirname "$rel")" || exit 3
  cp -p "$SOURCE/$rel" "$PKG/$rel" || exit 3
done

install_one() {
  target="$1"
  parent="$(dirname "$target")"

  if [ "$DRY_RUN" -eq 1 ]; then
    if [ -d "$target" ] && diff -qr "$PKG" "$target" >/dev/null 2>&1; then
      echo "unchanged: $target"
    elif [ -e "$target" ]; then
      echo "would backup and install: $target"
    else
      echo "would install: $target"
    fi
    return 0
  fi

  mkdir -p "$parent" || return 3

  backup=""
  if [ -d "$target" ] && diff -qr "$PKG" "$target" >/dev/null 2>&1; then
    echo "unchanged: $target"
    return 0
  elif [ -e "$target" ]; then
    # Store backups outside the skills/ directory so CLI skill loaders do not
    # index them as duplicate skills.
    backup_root="$(dirname "$parent")/skill-backups"
    mkdir -p "$backup_root" || return 3
    backup="$backup_root/$(basename "$target").backup.$(date +%Y%m%d%H%M%S)"
    mv "$target" "$backup" || return 3
  fi

  mkdir -p "$target" && cp -a "$PKG/." "$target/"
  status=$?
  if [ "$status" -ne 0 ]; then
    rm -rf "$target"
    if [ -n "$backup" ]; then
      mv "$backup" "$target"
    fi
    return 3
  fi

  if [ -n "$backup" ]; then
    echo "installed: $target (backup: $backup)"
  else
    echo "installed: $target"
  fi
}

for target in "${TARGETS[@]}"; do
  install_one "$target" || exit 3
done

exit 0
