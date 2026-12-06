# Codex

Installed by OpenAI's standalone installer (`home/.chezmoiscripts/run_onchange_after_23-codex.sh`), not mise, and updated with `codex update`.

## Preferred settings

For `~/.codex/config.toml`. Anything not listed keeps Codex's default.

| Setting | Value | What it does |
|---|---|---|
| `sandbox_mode` | `"workspace-write"` | Edits allowed in the project and `/tmp` without asking; elsewhere needs approval. The default in an untrusted folder is `read-only`. Must be set explicitly for the network setting below to apply |
| `sandbox_workspace_write.network_access` | `true` | Network access inside the sandbox |
| `features.multi_agent_v2.hide_spawn_agent_metadata` | `false` | Lets Codex choose the model and reasoning effort for subagents instead of always cloning itself. Multi-agent v2 itself is selected per model by Codex's model catalogue, so it needs no enable flag |

Check the result with `codex doctor`: its sandbox line should read `restricted fs + enabled network`.

## After updating

Codex runs a background app-server daemon from its own copy of the binary, which can be left on the old version after an update. Compare `codex --version` with `appServerVersion` in `codex app-server daemon version`. If they differ: `codex app-server daemon stop`, `codex app-server daemon update --from-cli`, `codex app-server daemon start`. `codex doctor` checks the install, databases and update state.

## Rex hook

`~/.codex/hooks.json` holds Rex's session-start hook, kept current by `rex skill setup` (`home/.chezmoiscripts/run_after_65-rex-skill.sh`). Codex skips a new or changed hook until it is approved once with `/hooks` in Codex.

## Windows desktop app and WSL

- Leave `CODEX_HOME` and `CODEX_CLI_PATH` unset. Sharing a Codex home between Windows and WSL (as the desktop docs suggest) has repeatedly corrupted Codex's SQLite state; WSL keeps its own `~/.codex` on the Linux filesystem.
- The desktop app's WSL mode runs its own bundled Linux binary, not this CLI, so the two can be on different versions.
