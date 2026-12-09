# Extras shared by both Macs: Odin (nix-darwin) and Völund (Homebrew)

export BROWSER=open

if (( $+commands[brew] )); then
  export HOMEBREW_CLEANUP_MAX_AGE_DAYS=30
  zinit snippet OMZP::brew
fi

# Homebrew's rustup is keg-only; put its toolchain proxies (cargo, rustc…)
# on PATH ahead of any other Rust install
[[ -d $HOMEBREW_PREFIX/opt/rustup/bin ]] && path=("$HOMEBREW_PREFIX/opt/rustup/bin" $path)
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

# Colima's Docker socket (under XDG_CONFIG_HOME, since that is set). The
# docker CLI finds it via its context, but jooq-docker only reads DOCKER_HOST.
if (( $+commands[colima] )); then
  export DOCKER_HOST="unix://$XDG_CONFIG_HOME/colima/default/docker.sock"
fi
