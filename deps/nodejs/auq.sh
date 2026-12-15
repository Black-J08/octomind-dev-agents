#!/usr/bin/env bash
# dep: nodejs/auq
# type: dep
# description: Installs the auq command via npm so questions can be asked and answered interactively.
# check: auq
# https://nodejs.org/

set -euo pipefail

DEPS_LIB="$(cd "$(dirname "${BASH_SOURCE[0]}")/../lib" && pwd)"
source "$DEPS_LIB/platform.sh"

if pkg_check auq; then
  exit 0
fi

info "Installing auq via npm..."

if ! pkg_check npm; then
  die "npm is required to install auq. Install nodejs/npm first."
fi

npm install -g auq-mcp-server@3.4.0

# Create an auq wrapper that sets TMPDIR on the same filesystem as the
# auq-mcp-server session directory (~/.local/share/auq/sessions, on ext4).
# auq-mcp-server <=3.4.0 creates session temp files in os.tmpdir() (/tmp, tmpfs) and
# renames them into the session directory, which fails with EXDEV
# (cross-device link not permitted). Without this wrapper, answering
# questions via the `auq` CLI/TUI fails with that error.
mkdir -p "$HOME/.local/bin"
cat > "$HOME/.local/bin/auq" << 'WRAPPER'
#!/bin/sh
export TMPDIR="$HOME/.local/share/auq/tmp"
mkdir -p "$TMPDIR"
exec npx -y auq-mcp-server@3.4.0 "$@"
WRAPPER
chmod +x "$HOME/.local/bin/auq"

# Ensure ~/.local/bin is on PATH for the check below.
[[ -d "$HOME/.local/bin" ]] && export PATH="$HOME/.local/bin:$PATH"

pkg_check auq || die "auq was installed but is not in PATH."

info "auq installed via npm at $HOME/.local/bin/auq."