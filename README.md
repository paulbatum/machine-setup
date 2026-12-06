# machine-setup

Reproducible dev environment for WSL (Ubuntu), managed with
[chezmoi](https://www.chezmoi.io/) (dotfiles + setup scripts) and
[mise](https://mise.jdx.dev/) (pinned CLI tools and runtimes).

## New machine

On a fresh Ubuntu install (WSL or a VM), run:

```bash
git clone https://github.com/paulbatum/machine-setup ~/vibes/machine-setup && ~/vibes/machine-setup/bootstrap.sh
```

`bootstrap.sh` installs chezmoi and applies this repo. It asks only for your sudo password (where sudo needs one) and, from a terminal, a GitHub approval in the browser. Steps it can't do itself are printed as `!!` lines: set your git name and email in `~/.gitconfig.local` (not in this repo), `boat login`, Tailscale login. Then open a new terminal.

Then ask an agent to apply the agent tool settings in `docs/agent-config/`. They are applied by hand with your approval, not by chezmoi.

To reach WSL from the Herdr or Rex apps on Windows (sshd on `localhost:2222` is set up by chezmoi): make a Windows SSH key (`ssh-keygen -t ed25519`), append its `.pub` to `~/.ssh/authorized_keys` in WSL, and add a `Host wsl` entry (`HostName localhost`, `Port 2222`, `User <you>`) to the Windows `~/.ssh/config`. Then, for Herdr, add `wsl` under Settings → Machines; for Rex, run `rex hosts add wsl ssh://wsl` in a Windows terminal. WSL must be running.

To re-apply after changing this repo: `chezmoi apply`.

## Layout

| Path | What it does |
|---|---|
| `home/` | chezmoi source dir (`.chezmoiroot`) — mirrors `~` |
| `home/dot_config/mise/config.toml` | Global tools: node, pnpm, uv, gh, … |
| `bootstrap.sh` | Installs chezmoi and applies; the new-machine entry point |
| `home/.chezmoiscripts/` | Install scripts; `run_onchange_` ones re-run when their content changes |

## Day to day

- **Add a CLI tool:** `mise use -g <tool>@latest`, then `chezmoi re-add` and commit.
- **Add an apt package:** edit `home/.chezmoiscripts/run_onchange_before_10-apt-packages.sh.tmpl`, then `chezmoi apply`.
- **Change a dotfile:** `chezmoi edit ~/.bashrc` (or edit in `home/` directly), then `chezmoi apply`.
- **See pending changes:** `chezmoi diff`.
- **Machine-local shell bits** (secrets, one-offs): put them in `~/.zshrc.local`, which is not in the repo.
- **Skills:** `~/.agents/skills` is the `paulbatum/skills` repo, including vendored third-party skills. Update those with `npx skills update -g` (the CLI's lock file is symlinked into that repo), then review and commit there.
- **Python:** `uv python install 3.13`, `uv init`, `uv run …` — uv owns Python, not mise.
