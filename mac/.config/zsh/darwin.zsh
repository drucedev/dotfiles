# Extras shared by both Macs: Odin (nix-darwin) and Völund (Homebrew)

export BROWSER=open

if (( $+commands[brew] )); then
  export HOMEBREW_CLEANUP_MAX_AGE_DAYS=30
  zinit snippet OMZP::brew
fi
zinit snippet OMZP::gradle

# These snippets load after the compinit/cdreplay in completion.zsh —
# replay so their compdef calls (gradle) actually register
zinit cdreplay -q

# Full system upgrade. With nix-darwin: pull the latest everything-nix (CI
# bumps flake.lock daily) and rebuild. Otherwise brew update && upgrade.
if (( $+commands[darwin-rebuild] )); then
  alias uu='(cd ~/everything-nix && git pull && sudo darwin-rebuild switch --flake .#$(uname -n))'
else
  alias uu='bubu'
fi
