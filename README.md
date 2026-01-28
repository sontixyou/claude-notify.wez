# Claude Code WezTerm Notifications

Native notifications for Claude Code in WezTerm using OSC 777 escape sequences.

## Features

- Session start notification
- Response completion notification
- User input required notification

## Requirements

- [WezTerm](https://wezterm.org/)
- [Claude Code CLI](https://code.claude.com/)
- `jq` (optional, for enhanced notifications)

## Installation

1. Clone this repository:
   ```bash
   git clone https://github.com/sontixyou/claude-notify.wez.git
   ```

2. Install the plugin:
   ```bash
   claude plugins install ./claude-notify.wez/plugins/wezterm
   ```

3. Approve hooks in Claude Code:
   ```bash
   claude /hooks
   ```
   Review and approve the hooks configuration.

## WezTerm Configuration

You can customize notification behavior in your `~/.wezterm.lua`:

```lua
config.notification_handling = "AlwaysShow"
-- Options:
--   "AlwaysShow" - Always show notifications
--   "NeverShow" - Never show notifications
--   "SuppressFromFocusedPane" - Hide when pane is focused
--   "SuppressFromFocusedTab" - Hide when tab is focused
```

## Testing

Test OSC 777 notification in WezTerm:

```bash
printf '\033]777;notify;Test;Hello from WezTerm\007'
```

## Troubleshooting

### Linux
Ensure a notification daemon is running (e.g., `dunst`, `mako`). If DBus is not available, notifications may hang for 10-15 seconds.

### macOS
Due to code signing requirements, notifications may not work if WezTerm is not properly signed. Consider using Homebrew installation.

## License

MIT
