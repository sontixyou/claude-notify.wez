#!/bin/bash
# Hook script for SessionStart event
# Sends a notification when Claude Code session begins

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

"$SCRIPT_DIR/wezterm-notify.sh" "Claude Code" "Session started"
