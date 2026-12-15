#!/usr/bin/env bash
# dep: nodejs/npm
# type: dep
# description: Installs Node.js and npm so npx can run MCP servers such as auq-mcp-server.
# check: npm
# https://nodejs.org/

set -euo pipefail

DEPS_LIB="$(cd "$(dirname "${BASH_SOURCE[0]}")/../lib" && pwd)"
source "$DEPS_LIB/platform.sh"

if pkg_check npm; then
  exit 0
fi

info "Installing Node.js and npm..."

case "$OS" in
  macos)
    if pkg_check brew; then
      brew_install node
    else
      die "Homebrew is required. Install it from https://brew.sh and retry."
    fi
    ;;
  linux)
    if ! is_root; then
      user_install node nodejs -- npm npx node
    else
      case "$PKG_MANAGER" in
        apt) as_root apt-get install -y nodejs npm ;;
        dnf) as_root dnf install -y nodejs npm ;;
        pacman) as_root pacman -S --noconfirm nodejs npm ;;
        zypper) as_root zypper install -y nodejs npm ;;
        apk) as_root apk add nodejs npm ;;
        *) user_install node nodejs -- npm npx node ;;
      esac
    fi
    ;;
  *) die "No supported package manager for Node.js on $OS." ;;
esac

if ! pkg_check npm; then
  [[ -d "$HOME/.local/bin" ]] && export PATH="$HOME/.local/bin:$PATH"
  [[ -d "$HOME/.cargo/bin" ]] && export PATH="$HOME/.cargo/bin:$PATH"
fi

pkg_check npm || die "npm was installed but is not in PATH."

info "npm installed successfully."
