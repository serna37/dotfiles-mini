# ====================================
# プロンプト設定
# ====================================
HISTSIZE=1000
SAVEHIST=1000
setopt no_beep

# zshの補完
autoload -Uz compinit
compinit -u

source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
source /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source /usr/share/powerlevel10k/powerlevel10k.zsh-theme
source ~/.p10k.zsh


# ====================================
# カスタムコマンド・ツール
# ====================================

# 初期化用
type zoxide > /dev/null && eval "$(zoxide init zsh)"
type mise > /dev/null && eval "$(mise activate zsh)"

# fzf-previewのためにripgrepが必要
type rg > /dev/null || brew install ripgrep

# zoxide設定
export _ZO_FZF_OPTS='
--no-sort --height 75% --reverse --margin=0,1 --exit-0 --select-1
--prompt="❯ "
--color bg+:#262626,fg+:#dadada,hl:#f09479,hl+:#f09479
--color border:#303030,info:#cfcfb0,header:#80a0ff,spinner:#36c692
--color prompt:#87afff,pointer:#ff5189,marker:#f09479
--preview "([[ -e '{2..}/README.md' ]] && bat --color=always --style=numbers --line-range=:50 '{2..}/README.md') || eza --color=always --group-directories-first --oneline {2..}"
'

# LazyInstall
function li() {
    for c in "$@"; do type "$c" >/dev/null 2>&1 || sudo apt install -y "$c"; done
}
alias z='li zoxide eza fzf bat; eval "$(zoxide init zsh)"; zi'
alias e='li yazi; yazi'
alias l='li eza; eza -abghHliS --icons --git'
alias g='li lazygit; lazygit'

# ベースコマンド
alias re='exec $SHELL -l'
alias rm='rm -i'
alias q='exit'


# ====================================
# 主要コマンドの表記
# ====================================
clear
echo -e "\e[34mCommands:\e[32m z e l g\e[m"
