# ============================================
# ~/.zshenv
# ============================================
# This file is loaded FIRST by zsh, before .zshrc
# Managed by dotfiles (stow)

# Source all zsh configs from ~/.config/zsh/
if [ -d "$HOME/.config/zsh" ]; then
    for file in "$HOME/.config/zsh"/*.zsh(N); do
        # interactive.zsh needs zle etc., so it is sourced from .zshrc instead
        [ "${file:t}" = interactive.zsh ] && continue
        [ -r "$file" ] && source "$file"
    done
fi


# Added by jcode installer
export PATH="$HOME/.local/bin:$PATH"

# Keep Rust available to non-interactive shells too.
if [[ -r "$HOME/.cargo/env" ]]; then source "$HOME/.cargo/env"; fi
typeset -U path PATH
