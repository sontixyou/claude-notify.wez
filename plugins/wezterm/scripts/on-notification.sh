#!/bin/bash
# Hook script for Notification event
# Sends a notification when Claude needs user input

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

title="Claude Code"
body="Waiting for your input"

"$SCRIPT_DIR/wezterm-notify.sh" "$title" "$body"
