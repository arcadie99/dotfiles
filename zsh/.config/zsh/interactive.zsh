# ============================================
# Interactive shell: history, completion, prompt, plugins
# ============================================
# This file is managed by dotfiles (stow)
# Sourced from .zshenv, so bail out for scripts / non-interactive shells.
[[ -o interactive ]] || return

# --- History ---
HISTFILE="$HOME/.zsh_history"
HISTSIZE=50000
SAVEHIST=50000
setopt EXTENDED_HISTORY HIST_IGNORE_ALL_DUPS HIST_IGNORE_SPACE HIST_REDUCE_BLANKS
setopt SHARE_HISTORY INC_APPEND_HISTORY

# --- Shell behaviour ---
setopt AUTO_CD AUTO_PUSHD PUSHD_IGNORE_DUPS INTERACTIVE_COMMENTS NO_BEEP
bindkey -e
bindkey '^[[A' history-search-backward   # up/down: search history by typed prefix
bindkey '^[[B' history-search-forward
bindkey '^[[1;3C' forward-word           # alt+arrows
bindkey '^[[1;3D' backward-word

# --- Completion ---
if [[ -d /opt/homebrew/share/zsh-completions ]]; then
    fpath=(/opt/homebrew/share/zsh-completions $fpath)
fi
fpath=(/opt/homebrew/share/zsh/site-functions $fpath)
autoload -Uz compinit
# Rebuild the dump at most once a day
compinit -i
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}' 'r:|=*' 'l:|=* r:|=*'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' special-dirs true
zstyle ':completion:*' use-cache yes
zstyle ':completion:*' cache-path "$HOME/.cache/zsh/zcompcache"

# --- Colors ---
export CLICOLOR=1
export LS_COLORS="di=1;34:ln=36:ex=32:so=35:pi=33:bd=33:cd=33"
export BAT_THEME="${BAT_THEME:-ansi}"

# --- Ghostty detection (also inside tmux started from Ghostty) ---
_in_ghostty=
[[ $TERM_PROGRAM == ghostty || -n $GHOSTTY_RESOURCES_DIR ]] && _in_ghostty=1
[[ -n $_in_ghostty ]] && export NVIM_NERD_FONT=1

# --- Modern replacements ---
if (( $+commands[eza] )); then
    # Nerd Font icons only in Ghostty; Terminal.app stays plain
    [[ -n $_in_ghostty ]] && _eza_icons=auto || _eza_icons=never
    alias ls="eza --group-directories-first --icons=$_eza_icons"
    alias ll="eza -lah --group-directories-first --git --icons=$_eza_icons"
    unset _eza_icons
    alias lt='eza --tree --level=2 --group-directories-first'
fi
(( $+commands[bat] )) && alias cat='bat --paging=never --style=plain'
(( $+commands[fastfetch] )) && alias ff='fastfetch'

# --- fzf ---
if (( $+commands[fzf] )); then
    source <(fzf --zsh)
    export FZF_DEFAULT_OPTS="--height=40% --layout=reverse --border=rounded --info=inline \
--color=fg:#c0caf5,bg:-1,hl:#7aa2f7,fg+:#ffffff,bg+:#283457,hl+:#7dcfff \
--color=info:#e0af68,prompt:#7aa2f7,pointer:#f7768e,marker:#9ece6a,spinner:#bb9af7,header:#565f89,border:#565f89"
    if (( $+commands[fd] )); then
        export FZF_DEFAULT_COMMAND='fd --type f --hidden --follow --exclude .git'
        export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
        export FZF_ALT_C_COMMAND='fd --type d --hidden --follow --exclude .git'
    fi
    (( $+commands[bat] )) && export FZF_CTRL_T_OPTS="--preview 'bat --color=always --style=numbers --line-range=:200 {}'"
    (( $+commands[eza] )) && export FZF_ALT_C_OPTS="--preview 'eza --tree --level=2 --color=always {}'"
fi

# --- atuin: searchable history on ctrl+r (up arrow keeps prefix search) ---
(( $+commands[atuin] )) && eval "$(atuin init zsh --disable-up-arrow)"

# --- zoxide (z / zi) ---
(( $+commands[zoxide] )) && eval "$(zoxide init zsh)"

# --- yazi (y): file manager that cd's into the last dir on quit ---
if (( $+commands[yazi] )); then
    y() {
        local tmp="$(mktemp -t yazi-cwd.XXXXXX)" cwd
        yazi "$@" --cwd-file="$tmp"
        cwd="$(command cat -- "$tmp")" && [[ -n $cwd && $cwd != $PWD ]] && builtin cd -- "$cwd"
        command rm -f -- "$tmp"
    }
fi

# --- Prompt ---
# Ghostty gets the Nerd Font Tokyo Night prompt; Terminal.app keeps the plain one
[[ -n $_in_ghostty ]] && export STARSHIP_CONFIG="$HOME/.config/starship-ghostty.toml"
(( $+commands[starship] )) && eval "$(starship init zsh)"

# --- Plugins (syntax-highlighting must be sourced last) ---
_brew_share=/opt/homebrew/share
[[ -r $_brew_share/zsh-autosuggestions/zsh-autosuggestions.zsh ]] && {
    ZSH_AUTOSUGGEST_STRATEGY=(history completion)
    ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#565f89'
    source $_brew_share/zsh-autosuggestions/zsh-autosuggestions.zsh
}
[[ -r $_brew_share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]] && \
    source $_brew_share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
unset _brew_share
