GitHub CLIでcodespace接続手順

- `gh`コマンド認証と権限追加
```sh
gh auth login
gh auth refresh -h github.com -s codespace
```

- 一覧確認・作成
```sh
gh codespace list
gh codespace create -r OWNER/REPO -b main
```

- ssh接続
```sh
gh codespace ssh
# 特定指定する場合
gh codespace ssh -c <codespace名>
```

- ポートフォワード
```sh
gh codespace ports forward 8000:8000 -c <codespace名>
```

---

# dotfiles

> [!WARNING]
> 結構古い。ローカルで作業しなくなって思想が変わった

[![Open in GitHub Codespaces](https://github.com/codespaces/badge.svg)](https://github.com/codespaces?repository_id=661965495)

<a href="https://github.com/serna37/dotfiles/blob/master/install.sh">
    <img src="http://img.shields.io/badge/homebrew-4.2.21-FBB040.svg?logo=homebrew&logoColor=FBB040&labelColor=fafffe&style=for-the-badge">
</a>
<br />
<a href="https://github.com/serna37/dotfiles/blob/master/.zshrc">
    <img src="http://img.shields.io/badge/zsh-5.9_x86_64-0000cd.svg?logo=zsh&logoColor=0000cd&labelColor=a3a3a3&style=popout-square">
</a>
<a href="https://github.com/serna37/dotfiles/blob/master/.vimrc">
    <img src="http://img.shields.io/badge/vim-9.0-019733.svg?logo=vim&logoColor=019733&labelColor=dedede&style=popout-square">
</a>

- lazyinstall式を採用しており、初期投入以外のコマンドは必要な時にinstallされます
- .zshrc中で設定ファイルが作成されます
- Codespacesのdotfiles自動適用に対応しています

## Installation

Macのセットアップ手順です。まずは`Command Line Tools`を導入。
```shell
xcode-select --install
```

本repoの`install.sh`で以下を行います。

- brew、基本コマンド、ツールをインストール
- このrepoの設定ファイルをシンボリックリンク

```shell
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/serna37/dotfiles/master/install.sh)"
```

> [!Note]
> ChromeはPC初期化時点で手動で入れる想定。

必要に応じてvimのためのコマンドを実行。

- vim-plugでプラグインを入れる
```sh
vim_init
```

- codeium認証のために以下URLへのアクセス、vimコマンド`Codeium Auth`で認証
```sh
https://www.codeium.com/profile?response_type=token&redirect_uri=vim-show-auth-token&state=a&scope=openid%20profile%20email&redirect_parameters_type=query
```

## 関連

- Macの環境設定は[serna37/mac](https://github.com/serna37/mac)にまとめた
- 最低限のvim設定について、分かりやすくまとめたものが[こちら](https://github.com/serna37/dotfiles-mini/blob/main/wright-pack.vim)。[unkernel.dev](https://unkernel.dev)用に作った
  - なお最近はなるべく初期のまま使うマインドのため、最小限構成を[dotfiles-mini](https://github.com/serna37/dotfiles-mini)に作った。bashの設定は記憶してるほど。
- Codespacesインストールについて[こちら](https://github.com/serna37/template)のリポジトリが参考になります
  - vimやzshのセットアップを`devcontainer.json`で行っています
- TUIコマンドは主に[Terminal Trove](https://terminaltrove.com/)から選んでいます

## 一時コピペ用

- shell
```shell
alias l='ls -AFlihrt --color=auto'
alias tree="pwd;find . | sort | sed '1d;s/^\.//;s/\/\([^/]*\)$/|--\1/;s/\/[^/|]*/|  /g'"
alias rm='rm -i'
alias re='exec $SHELL -l'
alias q='exit'
```

## dotfiles構成

<!-- file tree -->
<a href="https://tree.nathanfriend.io/">
  <img src="https://img.shields.io/badge/file-tree-lightgray.svg?logo=files&style=flat">
</a>

```txt
.
├── bk/
│   └── **        : すぐ参照したい、過去のファイル
│
├── .p10k.zsh     : zsh 外観設定
├── .vimrc        : vim設定
├── .zshrc        : zsh設定
├── config.toml   : mise設定(ツールバージョン・環境変数・カスタムコマンド)
├── cpp.snippets  : C++向けスニペット
├── ghostty_config: Ghosttyターミナル設定
└── install.sh    : インストーラ
```

---

> [!Note]
> - コードの署名: [参考](https://blog.symdon.info/posts/1610113408/)

