# プロンプト設定
HISTSIZE=1000
SAVEHIST=1000
setopt no_beep

# zshの補完
autoload -Uz compinit
compinit -u

# Homebrewのパスを設定、動的に取得
eval "$(/opt/homebrew/bin/brew shellenv)"
BREW_PREFIX=$(brew --prefix)

# シンタックスハイライト
[[ ! -f "$BREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" ]] && brew install zsh-syntax-highlighting
source "$BREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"

# コマンド補完 →キーで補完する
[[ ! -f "$BREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh" ]] && brew install zsh-autosuggestions
source "$BREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh"

# 外観
[[ ! -f "$BREW_PREFIX/opt/powerlevel10k/share/powerlevel10k/powerlevel10k.zsh-theme" ]] && brew install powerlevel10k
source "$BREW_PREFIX/opt/powerlevel10k/share/powerlevel10k/powerlevel10k.zsh-theme"
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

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
  for c in "$@"; do type "$c" >/dev/null 2>&1 || brew install "$c"; done
}
alias z='li zoxide eza fzf bat; eval "$(zoxide init zsh)"; zi'
alias e='li yazi; yazi'
alias l='li eza; eza -abghHliS --icons --git'
alias g='li lazygit; lazygit'
alias dev='li mise; eval "$(mise activate zsh)"; mise run'

# ベースコマンド
alias rm='rm -i'
# alias l='ls -AFGlht --color=auto'
alias ..='cd ..'
alias ...='cd ../..'
alias tree="pwd;find . -not -path '*/.*' | sort | sed '1d;s/^\.//;s/\/\([^/]*\)$/|--\1/;s/\/[^/|]*/|  /g'"
alias tree-all="pwd;find . | sort | sed '1d;s/^\.//;s/\/\([^/]*\)$/|--\1/;s/\/[^/|]*/|  /g'"

# 主要コマンドの表記
clear
echo -e "\e[34mCommands:\e[32m z e l g dev\e[m"