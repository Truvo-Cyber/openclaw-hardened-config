#!/usr/bin/env bash
# Check what a DEFAULT OpenClaw install allows, without touching your real config.
# Runs the CLI with a throwaway HOME so no existing config, secrets or state are read.
# No model call and no network call to a model provider is made.
#
# Usage: scripts/check-default-install.sh [path-to-openclaw-binary]
# Example: scripts/check-default-install.sh ./node_modules/.bin/openclaw
set -uo pipefail

OC="${1:-openclaw}"
command -v "$OC" >/dev/null 2>&1 || [ -x "$OC" ] || { echo "openclaw binary not found: $OC" >&2; exit 2; }

REAL_HOME="$HOME"
HOME="$(mktemp -d)"
export HOME
trap 'rm -rf "$HOME"' EXIT

run() { echo; echo "### $*"; "$OC" "$@" 2>&1 | head -"${LINES_MAX:-40}"; }

echo "Throwaway HOME: $HOME (real HOME untouched: $REAL_HOME)"
run --version
run sandbox explain
run exec-policy show
run config get tools.codeMode
run config get discovery
run security audit
echo
echo "Read the output against docs/findings.md. A default install has not run 'openclaw onboard',"
echo "so gateway auth warnings here describe a bare install, not a configured one."
