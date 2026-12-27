# Interactive startup. Keep machine-only extensions outside Stow.
typeset -U path PATH fpath
for dir in "$HOME/.local/bin" "$HOME/.grok/bin" "$HOME/.kimi-code/bin" "$HOME/.cargo/bin" "$HOME/.opencode/bin"; do
    [[ -d "$dir" ]] && path=("$dir" $path)
done
for dir in "$HOME/.docker/completions" "$HOME/.grok/completions/zsh"; do
    [[ -d "$dir" ]] && fpath=("$dir" $fpath)
done
unset dir
export NVM_DIR="${NVM_DIR:-$HOME/.nvm}"
if [[ -s "$NVM_DIR/nvm.sh" ]]; then source "$NVM_DIR/nvm.sh"; fi
export PNPM_HOME="${PNPM_HOME:-$HOME/Library/pnpm}"
export BUN_INSTALL="${BUN_INSTALL:-$HOME/.bun}"
[[ -d "$PNPM_HOME" ]] && path=("$PNPM_HOME" $path)
[[ -d "$BUN_INSTALL/bin" ]] && path=("$BUN_INSTALL/bin" $path)
if [[ -r "$HOME/.config/zsh/interactive.zsh" ]]; then source "$HOME/.config/zsh/interactive.zsh"; fi
if [[ -r "$HOME/.zshrc.local" ]]; then source "$HOME/.zshrc.local"; fi
