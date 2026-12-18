# ZSH autocomplete
bindkey '^I' menu-select
bindkey "$terminfo[kcbt]" menu-select
bindkey -M menuselect '^I' menu-complete
bindkey -M menuselect '^M' .accept-line

# ctrl + f to fzf
zle -N zi
bindkey '^f' zi

# up arrow and ctrl+r reverse search
bindkey '^[[A' atuin-up-search
bindkey '^R' atuin-search

bindkey '^n' navi_widget

# select-word-left() {
#     if (( ! REGION_ACTIVE )); then
#         zle set-mark-command
#     fi
#     zle backward-word
# }

# select-word-right() {
#     if (( ! REGION_ACTIVE )); then
#         zle set-mark-command
#     fi
#     zle forward-word
# }

# zle -N select-word-left
# zle -N select-word-right

# bindkey '^[[1;6D' select-word-left
# bindkey '^[[1;6C' select-word-right

select-char-left() {
    if (( ! REGION_ACTIVE )); then
        zle set-mark-command
    fi
    zle backward-char
}

select-char-right() {
    if (( ! REGION_ACTIVE )); then
        zle set-mark-command
    fi
    zle forward-char
}

zle -N select-char-left
zle -N select-char-right

bindkey '^[[1;2D' select-char-left
bindkey '^[[1;2C' select-char-right

backspace-selection() {
    if (( REGION_ACTIVE )); then
        zle kill-region
    else
        zle backward-delete-char
    fi
}

zle -N backspace-selection
bind_shell_key '^?' '\C-?' backspace-selection
