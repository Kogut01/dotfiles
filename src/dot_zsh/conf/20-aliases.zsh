# ----------
# 0. ALIASES
# ----------
alias ls='lsd -l'
alias la='lsd -la'
alias lt='lsd --tree'

alias vi='nvim'
alias ff='fastfetch'

alias sf='spf'
alias cat='bat'

alias grep='grep --color=auto'


# ----------
# 1. FUNKCJE
# ----------
# dot: pobiera zmiany z repo, uruchamia dotbota i aktualizuje wszystkie paczki brew
dot() {
    (( $# )) || [[ ! -t 0 ]] && { command dot "$@"; return; }  # z argumentami albo bez terminala to graphviz
    local repo=${${:-$HOME/.zshrc}:A:h:h:h} os=debian
    [[ $OSTYPE == darwin* ]] && os=macos
    git -C "$repo" pull --ff-only &&
        (cd "$repo/src" && dotbot -c dotbot.common.yml "dotbot.$os.yml") &&
        brew update && brew upgrade
}