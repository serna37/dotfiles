# dotfiles

以下の設定を管理し、環境ごとに組み合わせて使う

- os
  - debian
  - mac
- shell
  - bash
  - zsh
- vim
  - full
  - light


習熟を前提とするツールは `vim` `tmux` `git`

## ⬇️install

```sh
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/serna37/dotfiles/main/install.sh)"
```

リポジトリルートの[install.sh](./install.sh)が以下を自動分岐する

- Codespace: `debian` `bash` `full`
- Macbook: `mac` `zsh` `light`
- Debian系: `debian` `bash` `light`

`full`で利用する`codeium`認証はvimコマンド`Codeium Auth`で認証し、[ここ](https://www.codeium.com/profile?response_type=token&redirect_uri=vim-show-auth-token&state=a&scope=openid%20profile%20email&redirect_parameters_type=query)へアクセスしトークンを取得。

## 📦Codespace

[ここ](https://github.com/settings/codespaces)から`Automatically install dotfiles`で設定することで、リポジトリルートの[install.sh](./install.sh)が自動で適用される

[Web版VSCode](https://vscode.dev)でなく、GitHub CLIでアクセスする場合に2重でtmuxセッションを貼るなら、`C-b`を2回押してから操作する必要がある

認証とセットアップ
```sh
gh auth login
gh auth refresh -h github.com -s codespace
```

## 💻Macbook（Apple Silicon）

- `Chrome`はPC初期化時点で手動で入れる必要がある
- `xcode`と`brew`は[setup.sh](./os/mac/setup.sh)から導入・手順サポート

## 🧱GCE

自動CPUバーストありのVMを、[GCE](https://console.cloud.google.com/compute/instances)のAlwaysFreeにより毎月全額割引で利用可能。スペックは以下固定
- リージョン: `us-central1` (アイオワ)
- マシンタイプ: `e2-micro`
- ブートディスク: 標準永続ディスク（10GB〜30GB）
- ネットワークサービスティア: スタンダード

GCE向けの[startup_script](./_machine_conf/GCE/gce_startup_script.sh)で、swapファイル作成とdotfiles導入を記述してる  
コンソール画面にssh接続コマンドコピペボタンを配置するスクリプトが[こちら](./_machine_conf/GCE/gce_ssh接続コマンドコピーボタン.js)

認証とセットアップ
```sh
gcloud auth login
gcloud config set project XXX
```

## ▶️unkernel.dev

- ブラウザ版[unkernel.dev](https://unkernel.dev)でDebian向けの動作を確認できる
- [このjs](./_machine_conf/unkernel/unkernel_initコマンドコピーボタン.js)を[tampermonkey](https://chromewebstore.google.com/detail/tampermonkey/dhdgffkkebhmkfjojejmpbldmpobfkfo?hl=ja)に登録することで、[unkernel.dev](https://unkernel.dev)画面上でコピペできる

## ☑️vim設定のコピペ版

- vim基本
```vim
se nocp ff=unix fenc=utf8 noswf nobk noudf hid ar cb+=unnamed nu rnu scl=yes stal=2 ls=2 sc ru cul cuc so=5 list lcs=tab:»-,trail:-,eol:↲,extends:»,precedes:«,nbsp:% notitle spr bo=all ai sta sw=4 ts=4 et ve=all ww=b,s,h,l,<,>,[,],~ bs=indent,eol,start sm mat=3 cpt=.,w,b,u,U,k,kspell,s,i,d,t cot=menuone,noinsert,preview wmnu wc=<Tab> wim=full wop=pum is hls ic scs shm-=S|sy on|filet plugin on|exe 'au QuickFixCmdPost *grep* cw'
```

- vim基本+外観
```vim
se nocp ff=unix fenc=utf8 noswf nobk noudf hid ar cb+=unnamed nu rnu scl=yes stal=2 ls=2 sc ru cul cuc so=5 list lcs=tab:»-,trail:-,eol:↲,extends:»,precedes:«,nbsp:% notitle spr bo=all ai sta sw=4 ts=4 et ve=all ww=b,s,h,l,<,>,[,],~ bs=indent,eol,start sm mat=3 cpt=.,w,b,u,U,k,kspell,s,i,d,t cot=menuone,noinsert,preview wmnu wc=<Tab> wim=full wop=pum is hls ic scs shm-=S|sy on|filet plugin on|exe 'au QuickFixCmdPost *grep* cw'|exe 'au ColorScheme * hi Search cterm=bold ctermfg=16 ctermbg=153|hi StatusLine cterm=NONE ctermfg=252 ctermbg=236|hi StatusLineNC cterm=NONE ctermfg=244 ctermbg=234|hi User1 cterm=bold ctermfg=235 ctermbg=39|hi User2 cterm=bold ctermfg=235 ctermbg=114|hi User3 cterm=bold ctermfg=235 ctermbg=204|hi User4 cterm=bold ctermfg=235 ctermbg=180|hi User5 cterm=bold ctermfg=235 ctermbg=170|hi StatusGit cterm=bold ctermfg=114 ctermbg=236|hi TabLine cterm=NONE ctermfg=250 ctermbg=236|hi TabLineSel cterm=bold ctermfg=235 ctermbg=114|hi TabLineFill cterm=NONE ctermfg=236 ctermbg=234'|let LF={'dos':'CRLF','unix':'LF','mac':'CR'}|let MODE={'i':'1* INSERT','n':'2* NORMAL','R':'3* REPLACE','c':'4* COMMAND','t':'4* TERMINAL','v':'5* VISUAL','V':'5* VISUAL',"\<C-v>":'5* VISUAL'}|let &stl='%{%"%".get(g:MODE,mode(),"5* SP")%} %* %#StatusGit#%{system("git rev-parse --abbrev-ref HEAD 2>/dev/null")[:-2]}%{empty(system("git status --porcelain 2>/dev/null"))?"":"*"}%* %<%F%m%r%h%w%=%2* %p%% %l/%L %02v | %{&filetype} %{empty(&fenc)?&enc:&fenc} %{get(g:LF,&ff)} %*'|let TabColor={b->b.bufnr==bufnr('%')?(b.changed?'%#User1#':'%#TabLineSel#'):'%#TabLine#'}|let TabName={b->empty(b.name)?'[No Name]':fnamemodify(b.name,':t')}|let TabMark={b->b.changed?'*':''}|let TabItem={_,b->g:TabColor(b).'%'.b.bufnr.'T '.g:TabName(b).g:TabMark(b).' '}|let &tal="%!join(map(getbufinfo({'buflisted':1}),g:TabItem),'').'%#TabLineFill#'"|colo habamax
```

- vim基本+外観 + 挙動改善・挙動追加
```vim
se nocp ff=unix fenc=utf8 noswf nobk noudf hid ar cb+=unnamed nu rnu scl=yes stal=2 ls=2 sc ru cul cuc so=5 list lcs=tab:»-,trail:-,eol:↲,extends:»,precedes:«,nbsp:% notitle spr bo=all ai sta sw=4 ts=4 et ve=all ww=b,s,h,l,<,>,[,],~ bs=indent,eol,start sm mat=3 cpt=.,w,b,u,U,k,kspell,s,i,d,t cot=menuone,noinsert,preview wmnu wc=<Tab> wim=full wop=pum is hls ic scs shm-=S|sy on|filet plugin on|exe 'au QuickFixCmdPost *grep* cw'|exe 'au ColorScheme * hi Search cterm=bold ctermfg=16 ctermbg=153|hi StatusLine cterm=NONE ctermfg=252 ctermbg=236|hi StatusLineNC cterm=NONE ctermfg=244 ctermbg=234|hi User1 cterm=bold ctermfg=235 ctermbg=39|hi User2 cterm=bold ctermfg=235 ctermbg=114|hi User3 cterm=bold ctermfg=235 ctermbg=204|hi User4 cterm=bold ctermfg=235 ctermbg=180|hi User5 cterm=bold ctermfg=235 ctermbg=170|hi StatusGit cterm=bold ctermfg=114 ctermbg=236|hi TabLine cterm=NONE ctermfg=250 ctermbg=236|hi TabLineSel cterm=bold ctermfg=235 ctermbg=114|hi TabLineFill cterm=NONE ctermfg=236 ctermbg=234'|let LF={'dos':'CRLF','unix':'LF','mac':'CR'}|let MODE={'i':'1* INSERT','n':'2* NORMAL','R':'3* REPLACE','c':'4* COMMAND','t':'4* TERMINAL','v':'5* VISUAL','V':'5* VISUAL',"\<C-v>":'5* VISUAL'}|let &stl='%{%"%".get(g:MODE,mode(),"5* SP")%} %* %#StatusGit#%{system("git rev-parse --abbrev-ref HEAD 2>/dev/null")[:-2]}%{empty(system("git status --porcelain 2>/dev/null"))?"":"*"}%* %<%F%m%r%h%w%=%2* %p%% %l/%L %02v | %{&filetype} %{empty(&fenc)?&enc:&fenc} %{get(g:LF,&ff)} %*'|let TabColor={b->b.bufnr==bufnr('%')?(b.changed?'%#User1#':'%#TabLineSel#'):'%#TabLine#'}|let TabName={b->empty(b.name)?'[No Name]':fnamemodify(b.name,':t')}|let TabMark={b->b.changed?'*':''}|let TabItem={_,b->g:TabColor(b).'%'.b.bufnr.'T '.g:TabName(b).g:TabMark(b).' '}|let &tal="%!join(map(getbufinfo({'buflisted':1}),g:TabItem),'').'%#TabLineFill#'"|colo habamax|exe 'au BufRead * if line("''\"")>0&&line("''\"")<=line("$")|exe "norm g`\""|en'|nn j gj|nn k gk|for [k,e,d] in [['u','y',25],['d','e',25],['b','y',15],['f','e',15]]|exe printf('nn <silent><C-%s> :<C-u>cal timer_start(%d,{->feedkeys("\<lt>C-%s>","n")},{"repeat":%d})<CR>',k,d,e,600/d)|endfo|let Refresh={->[sign_unplace('mk',#{buffer:bufnr('%')}),map(filter(getmarklist(bufnr('%')),{_,m->m.mark=~#'^''[a-z]$'&&m.pos[1]>0}),{_,m->sign_place(0,'mk','mk_'.m.mark[1],bufnr('%'),#{lnum:m.pos[1]})})]}|for c in split('abcdefghijklmnopqrstuvwxyz','\zs')|cal sign_define('mk_'.c,#{text:c,texthl:'WarningMsg'})|exe printf('nn <silent>m%s m%s:<C-u>cal g:Refresh()<CR>',c,c)|endfo|exe 'au BufWinEnter,BufEnter,TextChanged,InsertLeave,CursorHold * cal g:Refresh()'|ino ( ()<left>|ino [ []<left>|ino { {}<left>|ino <expr>) getline('.')[col('.')-1]==")"?"\<right>":")"|ino <expr>] getline('.')[col('.')-1]=="]"?"\<right>":"]"|ino <expr>} getline('.')[col('.')-1]=="}"?"\<right>":"}"|ino {<CR> {}<left><CR><Esc>O|ino <expr>` getline('.')[col('.')-1]=="`"?"\<right>":"``\<left>"|ino <expr>' getline('.')[col('.')-1]=="'"?"\<right>":"''\<left>"|ino <expr>" getline('.')[col('.')-1]=='"'?"\<right>":'""'."\<left>"|ino <expr><BS> (len(getline('.'))>=col('.')&&match(["()","[]","{}","``","''",'""'],getline('.')[col('.')-2:col('.')-1])!=-1)?(col('.')>1?"\<right>\<BS>\<BS>":"\<BS>"):"\<BS>"|nn <Tab> 5j|nn <S-Tab> 5k|vn <Tab> 5j|vn <S-Tab> 5k|nn <C-n> :bp<CR>|nn <C-p> :bn<CR>|nn <Space>x :bd<CR>|nn <silent><C-j> :m+1<CR>|nn <silent><C-k> :m-2<CR>|vn <silent><C-j> :m '>+1<CR>gv|vn <silent><C-k> :m '<lt>-2<CR>gv|nn <Space>f :cal Pick()<CR>|exe join(['fu! Pick() abort','let cmd = ''git -c core.quotePath=false ls-files -co --exclude-standard 2>/dev/null''','let all = systemlist(cmd . '' || find . -name ".?*" -prune -o -type f -print | cut -c3-'')','let [q, i, path] = ['''', 0, '''']','bo 10new | setl bt=nofile bh=wipe noswf nonu nornu nolist nocuc cul scl=no','wh 1','let hit = (empty(q) ? all : matchfuzzy(all, q))[:99]','sil %d _ | cal setline(1, hit) | cal cursor(i + 1, 1) | redr | ec ''> '' . q','let c = getcharstr()','if c == "\<Esc>" | brea','elsei c == "\<CR>" | let path = get(hit, i, '''') | brea','elsei c == "\<C-n>" || c == "\<Tab>" || c == "\<Down>" | let i = max([0, min([i + 1, len(hit) - 1])])','elsei c == "\<C-p>" || c == "\<S-Tab>" || c == "\<Up>" | let i = max([i - 1, 0])','el | let [q, i] = [c == "\<BS>" || c == "\<C-h>" ? strcharpart(q, 0, strchars(q) - 1) : q . c, 0]','en','endw','clo','if !empty(path) | exe ''e'' fnameescape(path) | en','endf'],"\n")
```

## old

以下は過去に作ったもの、dotfilesを整理したことで不要になった
- https://github.com/serna37/dotfiles-mini
- https://github.com/serna37/mac
