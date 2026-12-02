# machine-setup

Reproducible dev environment for WSL (Ubuntu), managed with
[chezmoi](https://www.chezmoi.io/) (dotfiles + setup scripts) and
[mise](https://mise.jdx.dev/) (pinned CLI tools and runtimes).

## New machine

```bash
git clone <repo-url> ~/vibes/machine-setup
~/vibes/machine-setup/bootstrap.sh
exec zsh -l
gh auth login
```

You'll be asked for your git name/email once (stored in `~/.config/chezmoi/chezmoi.toml`, not in this repo).

## Layout

| Path | What it does |
|---|---|
| `bootstrap.sh` | Installs chezmoi and applies this repo |
| `home/` | chezmoi source dir (`.chezmoiroot`) — mirrors `~` |
| `home/dot_config/mise/config.toml` | Global tools: node, pnpm, uv, gh, … |
| `home/.chezmoiscripts/` | Install scripts; `run_onchange_` ones re-run when their content changes |

## Day to day

- **Add a CLI tool:** `mise use -g <tool>@latest`, then `chezmoi re-add` and commit.
- **Add an apt package:** edit `home/.chezmoiscripts/run_onchange_before_10-apt-packages.sh.tmpl`, then `chezmoi apply`.
- **Change a dotfile:** `chezmoi edit ~/.bashrc` (or edit in `home/` directly), then `chezmoi apply`.
- **See pending changes:** `chezmoi diff`.
- **Machine-local shell bits** (secrets, one-offs): put them in `~/.zshrc.local`, which is not in the repo.
- **Skills:** `~/.agents/skills` is the `paulbatum/skills` repo, including vendored third-party skills. Update those with `npx skills update -g` (the CLI's lock file is symlinked into that repo), then review and commit there.
- **Python:** `uv python install 3.13`, `uv init`, `uv run …` — uv owns Python, not mise.
