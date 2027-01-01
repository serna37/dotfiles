# 非対話シェル（scp, cron, スクリプト等）では何もしない
case $- in
  *i*) ;;
  *) return ;;
esac

# 基本オプション・履歴
set -o noclobber          # リダイレクト(>)での誤上書き防止（上書きは >|）
shopt -s checkwinsize     # ウィンドウサイズ変更を LINES/COLUMNS に反映
shopt -s histappend       # 履歴を上書きせず追記
shopt -s cdspell          # cd の軽微なタイポを自動修正
HISTSIZE=50000
HISTFILESIZE=100000
HISTCONTROL=ignoreboth:erasedups   # 空白始まりと重複を保存しない
HISTTIMEFORMAT='%F %T '            # 履歴に実行日時を記録
# 別ターミナルと履歴を即時共有したい場合は有効化
# PROMPT_COMMAND="history -a; history -n; ${PROMPT_COMMAND:-}"

# PATH（重複防止）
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

# プロンプト
# 例: user@host ~/work $
PS1='\[\e[32m\]\u@\h\[\e[0m\]:\[\e[34m\]\w\[\e[0m\]\$ '

# 補完
if [ -r /usr/share/bash-completion/bash_completion ]; then
  . /usr/share/bash-completion/bash_completion
elif [ -r /etc/bash_completion ]; then
  . /etc/bash_completion
fi

# エイリアス
alias rm='rm -i'
alias l='ls -AFGlht --color=auto'
alias ..='cd ..'
alias ...='cd ../..'
alias g='lazygit'
alias tree="pwd;find . -not -path '*/.*' | sort | sed '1d;s/^\.//;s/\/\([^/]*\)$/|--\1/;s/\/[^/|]*/|  /g'"
alias tree-all="pwd;find . | sort | sed '1d;s/^\.//;s/\/\([^/]*\)$/|--\1/;s/\/[^/|]*/|  /g'"

clear
fastfetch
