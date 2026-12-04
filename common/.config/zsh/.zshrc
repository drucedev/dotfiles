# Explicit source order — zinit must load before completions compile,
# tool integrations follow, aliases last. Machine-specific extras from the
# stow package (mac/linux) come after everything so they can override.
for module in env plugin completion history tool alias; do
  source "$ZDOTDIR/$module.zsh"
done

extra="$ZDOTDIR/${(L)$(uname -s)}.zsh"
[[ -f $extra ]] && source "$extra"
unset extra
