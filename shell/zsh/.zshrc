clear

# 非対話シェル（scp, cron, スクリプト等）では何もしない
[[ -o interactive ]] || return

# 基本オプション・履歴
setopt no_beep             # ビープ音抑制
setopt noclobber           # リダイレクト(>)での誤上書き防止（上書きは >|）
setopt hist_ignore_dups    # 直前とまったく同じコマンドは履歴に保存しない
setopt hist_ignore_space   # 先頭に半角スペースを入れて打ったコマンドを履歴に残さない
setopt hist_reduce_blanks  # 履歴に保存する前に、連続する余分な空白を詰めて整形
setopt share_history       # 開いている複数の zsh セッション間で履歴をリアルタイムに共有
setopt correct             # コマンド名の軽微なタイポを検知したとき、修正候補を聞いてくれる
HISTSIZE=50000
SAVEHIST=100000

# PATH（Homebrew + 重複防止）
[ -x /opt/homebrew/bin/brew ] && eval "$(/opt/homebrew/bin/brew shellenv)"
BREW_PREFIX="${HOMEBREW_PREFIX:-$(command -v brew >/dev/null 2>&1 && brew --prefix || true)}"
# BREW_PREFIX=$(brew --prefix)

path_prepend() {
  [ -d "$1" ] || return 0
  case ":$PATH:" in
    *":$1:"*) ;;
    *) PATH="$1:$PATH" ;;
  esac
}
path_prepend "$HOME/.local/bin"
path_prepend "$HOME/bin"

export LANG="${LANG:-en_US.UTF-8}"
export EDITOR="vim"
export PAGER="less"
export LESS="-R -i -F -X"

# 外観・プロンプト
if [ -n "$BREW_PREFIX" ]; then
  [[ ! -f "$BREW_PREFIX/opt/powerlevel10k/share/powerlevel10k/powerlevel10k.zsh-theme" ]] && brew install powerlevel10k
  [ -f "$BREW_PREFIX/opt/powerlevel10k/share/powerlevel10k/powerlevel10k.zsh-theme" ] && source "$BREW_PREFIX/opt/powerlevel10k/share/powerlevel10k/powerlevel10k.zsh-theme"
fi
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# 補完・プラグイン
autoload -Uz compinit
compinit -u

if [ -n "$BREW_PREFIX" ]; then
  [[ ! -f "$BREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh" ]] && brew install zsh-autosuggestions
  [ -f "$BREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh" ] && source "$BREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh"

  [[ ! -f "$BREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" ]] && brew install zsh-syntax-highlighting
  [ -f "$BREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" ] && source "$BREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
fi

# ツール初期化
type zoxide > /dev/null && eval "$(zoxide init zsh)"
type mise > /dev/null && eval "$(mise activate zsh)"

# zoxide設定
export _ZO_FZF_OPTS='
--no-sort --height 75% --reverse --margin=0,1 --exit-0 --select-1
--prompt="❯ "
--color bg+:#262626,fg+:#dadada,hl:#f09479,hl+:#f09479
--color border:#303030,info:#cfcfb0,header:#80a0ff,spinner:#36c692
--color prompt:#87afff,pointer:#ff5189,marker:#f09479
--preview "([[ -e '{2..}/README.md' ]] && bat --color=always --style=numbers --line-range=:50 '{2..}/README.md') || eza --color=always --group-directories-first --oneline {2..}"
'

# エイリアス
[ -f "$HOME/.aliases" ] && . "$HOME/.aliases"

# 強化コマンドをLazyInstall
li() {
  for c in "$@"; do type "$c" >/dev/null 2>&1 || brew install "$c"; done
}
alias l='li eza; eza -abghHliS --git'
alias g='li lazygit; lazygit'
alias z='li zoxide eza fzf bat; eval "$(zoxide init zsh)"; zi'
alias e='li yazi; yazi'
alias dev='li mise; eval "$(mise activate zsh)"; mise run'

# 起動時サマリー
fastfetch
echo -e "\e[34mEnhanceCommands:\e[32m z e dev\e[m"