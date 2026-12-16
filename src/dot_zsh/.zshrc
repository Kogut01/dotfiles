# -----------------
# 0. Zsh Config
# -----------------
source ~/.config/zsh/00-env.zsh
source ~/.config/zsh/10-plugins.zsh
source ~/.config/zsh/20-aliases.zsh
[ -f ~/.config/zsh/30-secrets.zsh ] && source ~/.config/zsh/30-secrets.zsh


# ------------
# 1. Starship
# ------------
eval "$(starship init zsh)"
