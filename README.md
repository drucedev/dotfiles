# Dotfiles

GNU Stow dotfiles for `$HOME`. System packages, fonts, and services come from
[everything-nix](../everything-nix); this repo only links config files.

| Machine | OS | Stow packages |
| --- | --- | --- |
| Odin (home Mac) | macOS (nix-darwin) | `common mac` |
| Thor (home PC) | NixOS | `common linux` |
| Ivaldi (server) | NixOS | `common linux` (optional) |
| Völund (work Mac) | macOS (Homebrew) | `common mac` |

- `common/` — everywhere: zsh, starship, nvim, btop, fastfetch, zed,
  cliamp, gh
- `mac/` — macOS: Rex `init.lua`, zsh extras, terminal-app launchers
- `linux/` — Linux: Ghostty, niri, swaylock, desktop defaults,
  session environment (environment.d), zsh extras

## Prerequisites

- The machine is built from everything-nix (provides `git`, `zsh`, `stow`, `direnv`, and the CLI tools);
  Völund uses Homebrew instead ([docs/volund.md](docs/volund.md)).
- On Linux, the repo's flake devShell provides `stow`; `git`, `zsh`, and
  `quickshell` stay global. `direnv allow` once to enter it on `cd`, or use
  `nix develop`. It is Linux-only because nixpkgs-unstable dropped x86_64-darwin, so
  macOS uses the system `stow`.
- SSH access to GitHub.
- A machine-local `~/.gitconfig` (intentionally not tracked):

  ```sh
  git config --global user.name "Andrei Kukharau"
  git config --global user.email "contact@druce.dev"
  git config --global init.defaultBranch main
  ```

## Install

```sh
git clone git@github.com:drucedev/dotfiles.git ~/.dotfiles
cd ~/.dotfiles
direnv allow                     # Linux: enter the devShell (or: nix develop)
stow --no-folding common mac     # or: common linux — see the table above
```

Always pass `--no-folding` (also to `stow -D`): it links files, not
directories, so apps never write state into this repo. Don't use `stow --adopt`.

Then open a new shell; zinit installs itself and its plugins on first run.

## After install

- **Agents** — instructions, skills, shared preferences, and the Pi theme come
  from [Agent Kit](https://github.com/drucedev/agent-kit); install its `agentik`
  CLI with the [one-line installer](https://github.com/drucedev/agent-kit#install-the-agentik-cli).
  Machines stowed while this repo still carried agent settings keep dangling
  links that restow doesn't remove, and the Pi theme link blocks `agentik`;
  remove them first:

  ```sh
  rm -f ~/.local/bin/apply-agent-settings ~/.local/share/agent-settings/*.json \
        ~/.pi/agent/themes/catppuccin-mocha.json
  rmdir ~/.local/share/agent-settings
  ```
- **macOS** — `install-macos-apps` creates the Cliamp launcher in `~/Applications`;
  `macos-defaults` sets key repeat to match niri (log out to apply).
- **Linux** — install the [Bilskirnir](https://github.com/drucedev/bilskirnir)
  Quickshell bar (its README has the one-liner); Niri starts it at login. In a
  running session: `niri msg action spawn -- qs --no-duplicate -c bilskirnir`.

Day to day, `uu` pulls everything-nix and rebuilds the Mac; on Thor,
everything-nix provides `uu-thor`, `uu-ivaldi`, and `uu-all`.

## Check

On Linux, run this inside the devShell.

```sh
./test/zsh.sh  # sandboxed shell test
```

## More

- [docs/theme.md](docs/theme.md) — Catppuccin Mocha touch points
- [docs/zsh.md](docs/zsh.md) — zsh layout, upgrading old machines
- [docs/volund.md](docs/volund.md) — Völund (work Mac) Homebrew packages
