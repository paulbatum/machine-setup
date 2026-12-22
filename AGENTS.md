# machine-setup

Reproducible setup for this machine: a chezmoi source repo (`.chezmoiroot` → `home/`) plus mise for tools. See `README.md` for the human overview and new-machine steps.

## Making changes

- **CLI tools and runtimes:** `mise use -g <tool>@<version>`, then `chezmoi re-add ~/.config/mise/config.toml`. Check `mise registry | grep <name>` first; use apt only for what mise lacks. Python itself is managed by uv, not mise.
- **apt packages:** edit `home/.chezmoiscripts/run_onchange_before_10-apt-packages.sh.tmpl`. Applying it needs sudo, which agent shells can't provide: tell the user to run `chezmoi apply` in their own terminal.
- **Dotfiles:** edit the source under `home/` (`dot_` prefix for leading dots, `.tmpl` suffix for templates, `symlink_` for symlinks), then `chezmoi apply <target>`. Check templates with `chezmoi execute-template < <file>` and pending changes with `chezmoi diff`.
- **Per-machine differences:** detect the fact in `home/.chezmoi.toml.tmpl` (existing: `isWsl`, `hasGpu`, `gpuNames`, `glAdapter`), run `chezmoi init` to regenerate config, then branch on it in templates.
- **Naming WSL:** where WSL shows up as its own machine on a network (a Tailscale node, a hostname others see), name it after the Windows host plus `-wsl`, e.g. `paul-g14-wsl`. Rex joins the tailnet as a separate node: the machine's name plus `-rex`, e.g. `paul-g14-wsl-rex`.
- **Setup scripts:** `home/.chezmoiscripts/`. `run_onchange_` re-runs when the script's content changes; `run_after_` runs on every apply, so keep those idempotent.
- **Secrets:** never in this repo. Machine-local shell settings go in `~/.zshrc.local`. A gitleaks pre-commit hook (`.githooks/`) and chezmoi's `add.secrets = "error"` block likely secrets; do not bypass them without asking.
- **Agent instructions:** `~/AGENTS.md` comes from `home/AGENTS.md.tmpl`; each harness's file (`home/dot_claude/CLAUDE.md`, etc.) points to it and holds that harness's model choices.
- **Agent tool settings** (Claude Code, Codex, pi, omp, agy): not managed by chezmoi, because the tools rewrite their own config files. `docs/agent-config/<tool>.md` lists the settings the user prefers. To apply them: read the tool's current config, check each listed setting still exists and means the same thing (tools rename and drop settings), show the user what would change, then merge only the approved values, keeping everything else. When the user adopts or drops a setting, update that doc. Exception: settings a tool needs to work at all (e.g. agy's `toolPermission`, without which it stalls on prompts and its sandbox blocks commits) go in a chezmoi `modify_` template that merges just those keys, like `home/dot_gemini/private_antigravity-cli/modify_private_settings.json`.
- **Skills:** `~/.agents/skills` is a separate repo (`paulbatum/skills`) with its own `AGENTS.md`. This repo only clones it and links skills into `~/.claude/skills`.

`chezmoi status` always lists the `run_after_` scripts; that is expected.

Commit here when done. Do not push unless asked.
