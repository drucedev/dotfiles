# Völund (work Mac)

Work machine: Apple silicon, macOS. It is not built from everything-nix;
packages come from Homebrew. Stow packages: `common mac`.

## Homebrew

Explicitly installed packages; dependencies are omitted.

Taps: `bjarneo/cliamp`

Formulae: `bat`, `btop`, `bjarneo/cliamp/cliamp`, `direnv`, `fastfetch`, `fd`,
`fzf`, `gh`, `lsd`, `neovim`, `pi-coding-agent`, `ripgrep`, `starship`, `stow`,
`zoxide`

Casks: `brave-browser`, `claude-code@latest`, `font-jetbrains-mono-nerd-font`,
`proton-pass`, `rex-app`, `slack`, `t3-code`, `zed`

Refresh the list with:

```sh
brew tap
brew leaves --installed-on-request
brew list --cask
```
