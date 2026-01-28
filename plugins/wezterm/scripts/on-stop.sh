#!/bin/bash
# Hook script for Stop event
# Sends a notification when Claude completes its response

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Default notification
title="Claude Code"
body="Response completed"

# Try to extract last prompt from transcript if available
if [[ -n "${CLAUDE_TRANSCRIPT_PATH:-}" ]] && [[ -f "$CLAUDE_TRANSCRIPT_PATH" ]] && command -v jq &>/dev/null; then
    # Get the last user prompt (truncated to 100 chars)
    last_prompt=$(jq -r '
        [.[] | select(.type == "human")] | last |
        .message.content // "" |
        if type == "array" then
            [.[] | select(.type == "text") | .text] | join(" ")
        else
            .
        end
    ' "$CLAUDE_TRANSCRIPT_PATH" 2>/dev/null | head -c 100 || echo "")

    if [[ -n "$last_prompt" ]]; then
        body="Done: ${last_prompt}..."
    fi
fi

"$SCRIPT_DIR/wezterm-notify.sh" "$title" "$body"
