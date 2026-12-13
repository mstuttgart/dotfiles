#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

# User-local executables
case ":$PATH:" in
    *":$HOME/.local/bin:"*) ;;
    *) export PATH="$HOME/.local/bin:$PATH" ;;
esac

alias ls='ls --color=auto'
alias grep='grep --color=auto'
PS1='[\u@\h \W]\$ '

# -----------------------------------------------------------------------------
# Environment
# -----------------------------------------------------------------------------

export EDITOR=nvim
export VISUAL=nvim

# -----------------------------------------------------------------------------
# History
# -----------------------------------------------------------------------------

HISTSIZE=10000
HISTFILESIZE=20000
HISTCONTROL=ignoreboth:erasedups

shopt -s histappend

# -----------------------------------------------------------------------------
# Readline
# -----------------------------------------------------------------------------

bind 'set completion-ignore-case on'
bind 'set show-all-if-ambiguous on'

bind '"\e[A": history-search-backward'
bind '"\e[B": history-search-forward'

# -----------------------------------------------------------------------------
# General aliases
# -----------------------------------------------------------------------------

alias cp='cp -iv'
alias mkdir='mkdir -pv'
alias mv='mv -iv'

alias grep='grep --color=auto'
alias cls='clear'

# -----------------------------------------------------------------------------
# Eza
# -----------------------------------------------------------------------------

alias ls='eza --color=auto --icons'
alias la='eza -la --color=auto --icons'
alias ll='eza -alh --color=auto --icons'
alias lt='eza -a --tree --color=auto --icons'

# -----------------------------------------------------------------------------
# Pacman
# -----------------------------------------------------------------------------

alias pacu='sudo pacman -Syu'
alias paci='sudo pacman -S --needed'
alias pacr='sudo pacman -Rns'
alias pacs='pacman -Ss'

# -----------------------------------------------------------------------------
# Python virtual environments
# -----------------------------------------------------------------------------

alias aenv='source .venv/bin/activate'
alias cenv='uv venv'
alias denv='deactivate'

# -----------------------------------------------------------------------------
# Neovim
# -----------------------------------------------------------------------------

alias nvimclean='nvim --clean'

nvimconf() {
    cd "$HOME/.config/nvim" && nvim .
}

nvimdel() {
    rm -rI -- \
        "$HOME/.local/share/nvim" \
        "$HOME/.local/state/nvim" \
        "$HOME/.cache/nvim"
}

# -----------------------------------------------------------------------------
# FZF
# -----------------------------------------------------------------------------

if command -v fzf >/dev/null 2>&1; then
    eval "$(fzf --bash)"
fi

# -----------------------------------------------------------------------------
# Zoxide
# -----------------------------------------------------------------------------

if command -v zoxide >/dev/null 2>&1; then
    eval "$(zoxide init bash)"
fi

# -----------------------------------------------------------------------------
# Starship
# -----------------------------------------------------------------------------

if command -v starship >/dev/null 2>&1; then
    export STARSHIP_CONFIG="$HOME/.config/starship/starship.toml"
    eval "$(starship init bash)"
fi

# Virtual environment
export VIRTUAL_ENV_DISABLE_PROMPT=1

