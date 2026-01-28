#!/bin/bash
# WezTerm notification utility using OSC 777
# Usage: wezterm-notify.sh "title" "body"

set -euo pipefail

title="${1:-Notification}"
body="${2:-}"

# Send OSC 777 notification to WezTerm
# Format: ESC ] 777 ; notify ; title ; body BEL
printf '\033]777;notify;%s;%s\007' "$title" "$body" > /dev/tty 2>/dev/null || true
