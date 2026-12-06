# Claude Code

Preferred settings for `~/.claude/settings.json` (user scope). Anything not listed keeps Claude Code's default.

| Setting | Value | What it does |
|---|---|---|
| `permissions.deny` | includes `"AskUserQuestion"` | Questions come as plain text in the reply instead of a dialog |
| `tui` | `"fullscreen"` | Flicker-free alt-screen renderer |
| `autoContinueAtUsageLimit` | `true` | Waits for a usage limit to reset, then carries on |
| `remoteControlAtStartup` | `true` | Every session can be reached from claude.ai / mobile |
| `cleanupPeriodDays` | `36500` | Effectively never delete local transcripts |
| `respondToBashCommands` | `false` | `!` commands in the prompt run without Claude replying to them |

Instructions (`~/.claude/CLAUDE.md`) are not covered here: chezmoi manages them from `home/dot_claude/CLAUDE.md`.

The `SessionStart` hook that runs `rex __internal session-start` belongs to Rex: `home/.chezmoiscripts/run_after_65-rex-skill.sh` keeps it current with `rex skill setup`. Leave it in place; it gives sessions their Rex context and lets Rex resume Claude Code after a server restart.
