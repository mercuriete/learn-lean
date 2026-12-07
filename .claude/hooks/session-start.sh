#!/bin/bash
# Install elan and the Lean toolchain pinned in `lean-toolchain`,
# so `lake build --wfail` works in Claude Code cloud sessions.
set -euo pipefail

# Only in cloud sessions; local machines manage their own Lean install.
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

cd "${CLAUDE_PROJECT_DIR:-.}"

ELAN_BIN="$HOME/.elan/bin"
export PATH="$ELAN_BIN:$PATH"

# Install elan (the Lean version manager) only if it is missing.
if ! command -v elan >/dev/null 2>&1; then
  installer="$(mktemp)"
  curl -sSfL https://raw.githubusercontent.com/leanprover/elan/master/elan-init.sh -o "$installer"
  sh "$installer" -y --default-toolchain none --no-modify-path
  rm -f "$installer"
fi

# Install the toolchain pinned in lean-toolchain only if it is missing.
# Lean is downloaded from GitHub releases, because the cloud network allows
# GitHub but not releases.lean-lang.org, where `elan toolchain install` looks.
toolchain="$(tr -d '[:space:]' < lean-toolchain)"   # e.g. leanprover/lean4:v4.36.0
toolchain_dir="$HOME/.elan/toolchains/$(echo "$toolchain" | sed 's#/#--#; s#:#---#')"
if [ ! -x "$toolchain_dir/bin/lean" ]; then
  version="${toolchain#leanprover/lean4:v}"          # e.g. 4.36.0
  tmp="$(mktemp -d)"
  curl -sSfL -o "$tmp/lean.zip" \
    "https://github.com/leanprover/lean4/releases/download/v$version/lean-$version-linux.zip"
  unzip -q "$tmp/lean.zip" -d "$tmp"
  rm -rf "$toolchain_dir"
  mkdir -p "$(dirname "$toolchain_dir")"
  mv "$tmp/lean-$version-linux" "$toolchain_dir"
  rm -rf "$tmp"
fi

# Make lean and lake available to every command in the session.
if [ -n "${CLAUDE_ENV_FILE:-}" ]; then
  echo "export PATH=\"$ELAN_BIN:\$PATH\"" >> "$CLAUDE_ENV_FILE"
fi
