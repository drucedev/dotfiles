# Völund (work Mac)

Work machine: Apple silicon, macOS. It is not built from everything-nix;
packages come from Homebrew. Stow packages: `common mac`.

## Homebrew

Explicitly installed packages; dependencies are omitted.

Taps: `bjarneo/cliamp`

Formulae: `bat`, `btop`, `bjarneo/cliamp/cliamp`, `colima`, `direnv`, `docker`,
`docker-compose`, `fastfetch`, `fd`, `fzf`, `gh`, `lsd`, `neovim`,
`pi-coding-agent`, `ripgrep`, `starship`, `stow`, `zoxide`

Casks: `brave-browser`, `claude-code@latest`, `font-jetbrains-mono-nerd-font`,
`proton-pass`, `rex-app`, `slack`, `t3-code`, `zed`

Refresh the list with:

```sh
brew tap
brew leaves --installed-on-request
brew list --cask
```

## Docker (Colima)

Colima runs the Docker VM; its config and socket live in `~/.config/colima`.
`darwin.zsh` points `DOCKER_HOST` there whenever `colima` is installed.

`~/.docker/config.json` stays machine-local, not stowed: Docker and Colima
write to it (contexts, logins), and Docker writes through symlinks. Create it
once so `docker compose` finds the Homebrew plugin:

```sh
mkdir -p ~/.docker
cat > ~/.docker/config.json <<'EOF'
{
  "cliPluginsExtraDirs": ["/opt/homebrew/lib/docker/cli-plugins"]
}
EOF
colima start --cpu 4 --memory 8 --disk 60 --vm-type vz   # first run; later: colima start
```
