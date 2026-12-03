# Environment basics and PATH composition

# Default editor
export EDITOR=nvim
export VISUAL="$EDITOR"

# Paging
export PAGER=less
export MANPAGER='less -R'

# Set language environment
export LANG=en_US.UTF-8

# User-local binaries (pipx, manual installs)
export PATH="$PATH:$XDG_BIN_HOME"

# Disable T3 Code telemetry for processes launched from the shell
export T3CODE_TELEMETRY_ENABLED=false
