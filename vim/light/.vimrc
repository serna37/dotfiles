" ##### 基本オプション #####
" ファイル操作
set fileformat=unix " 改行コードをLFに固定
set fileencoding=utf8 " ファイル保存時の文字コードをUTF-8に指定
set noswapfile " クラッシュ復旧用のスワップファイル(.swp)を作成しない
set nobackup " 上書き保存前のバックアップファイルを作成しない
set noundofile " 終了後もUndo履歴を保持するファイルを作成しない
set hidden " 未保存バッファがあっても保存せずに別バッファへ切り替え可能にする
set autoread " 外部で変更されたファイルを未編集なら自動再読み込みする
set clipboard+=unnamed " ヤンク・削除をOSのクリップボード(unnamed側)にも連携する

" 表示設定
set number " 行番号を絶対値で表示
set relativenumber " カーソル行からの相対行番号を表示（number併用時は現在行のみ絶対値）
set signcolumn=yes " サイン列（エラー・Git差分表示用）を常に確保
set showtabline=2 " タブラインを常に表示
set laststatus=2 " ステータスラインを常に表示
set showcmd " 入力中のコマンドを右下に表示
set ruler " カーソル位置（行,列）を右端に表示
set cursorline " カーソル行をハイライト表示
set cursorcolumn " カーソル列をハイライト表示
set scrolloff=5 " カーソル上下に最低5行のスクロール余白を確保
set list " タブや改行などの不可視文字を表示
set listchars=tab:»-,trail:-,eol:↲,extends:»,precedes:«,nbsp:% " list有効時の不可視文字記号を指定
set notitle " 端末のウィンドウタイトルを書き換えない
set splitright " 垂直分割(:vsplit)時に新しいウィンドウを右側に開く
syntax on " シンタックスハイライトを有効化
filetype plugin on " ファイルタイプ別のプラグインを有効化
set belloff=all " すべてのビープ音・画面フラッシュを無効化

" 編集設定
set autoindent " 前の行のインデントを新しい行に引き継ぐ
set smarttab " 行頭などのTabでshiftwidth基準のインデント操作を行う
set shiftwidth=4 " 自動インデントやシフト操作（>> / <<）の幅を4に設定
set tabstop=4 " 画面上でTab文字をスペース4文字分として表示
set expandtab " Tab入力をスペースに展開する
set virtualedit=all " 文字が存在しない行末以降などにも仮想的にカーソル移動可能にする
set whichwrap=b,s,h,l,<,>,[,],~ " 行頭・行末を越えて左右移動できるキーを指定
set backspace=indent,eol,start " インデント・改行・挿入開始位置を越えてBSで削除可能にする
set showmatch " 対応するカッコを一瞬ハイライト表示
set matchtime=3 " 対応カッコのハイライト表示時間（0.1秒単位、3=0.3秒）
set complete=.,w,b,u,U,k,kspell,s,i,d,t " 挿入モード補完の検索対象ソースを指定
set completeopt=menuone,noinsert,preview " 補完メニューの表示挙動とプレビュー枠を指定

" コマンドライン補完
set wildmenu " コマンドライン補完の候補をステータス上部に一覧表示
set wildoptions=pum " 候補をポップアップで縦に表示
set wildchar=<Tab> " コマンドライン補完を開始するキーをTabに設定
set wildmode=full " 補完候補を順に展開し、完全一致まで進める

" 検索設定
set incsearch " 検索文字列の入力中にリアルタイムで最初のヒットへ移動
set hlsearch " 検索一致箇所をすべてハイライト表示
set ignorecase " 検索時に大文字・小文字を区別しない
set smartcase " 検索パターンに大文字が含まれる場合のみ大文字・小文字を区別
set shortmess-=S " 検索ヒット数（[1/10]など）の表示抑制フラグを解除
au QuickFixCmdPost *grep* cwindow " grep系コマンド完了時に結果があればQuickFixウィンドウを開く
au ColorScheme * hi Search cterm=bold ctermfg=16 ctermbg=153 " ハイライト色を青に

" ##### 外観 #####
" ステータスライン
au ColorScheme * hi StatusLine cterm=NONE ctermfg=252 ctermbg=236
au ColorScheme * hi StatusLineNC cterm=NONE ctermfg=244 ctermbg=234
au ColorScheme * hi User1 cterm=bold ctermfg=235 ctermbg=39
au ColorScheme * hi User2 cterm=bold ctermfg=235 ctermbg=114
au ColorScheme * hi User3 cterm=bold ctermfg=235 ctermbg=204
au ColorScheme * hi User4 cterm=bold ctermfg=235 ctermbg=180
au ColorScheme * hi User5 cterm=bold ctermfg=235 ctermbg=170
au ColorScheme * hi StatusGit cterm=bold ctermfg=114 ctermbg=236
let LF={'dos':'CRLF','unix':'LF','mac':'CR'}
let MODE={'i':'1* INSERT','n':'2* NORMAL','R':'3* REPLACE','c':'4* COMMAND','t':'4* TERMINAL','v':'5* VISUAL','V':'5* VISUAL',"\<C-v>":'5* VISUAL'}
let &stl ='%{%"%".get(g:MODE,mode(),"5* SP")%} %* ' " モード
let &stl.='%#StatusGit#%{system("git rev-parse --abbrev-ref HEAD 2>/dev/null")[:-2]}%{empty(system("git status --porcelain 2>/dev/null"))?"":"*"}%* ' " ブランチ
let &stl.='%<%F%m%r%h%w' " ファイル名と各種フラグ
let &stl.='%=' " ここから右寄せ
let &stl.='%2* %p%% %l/%L %02v ' " カーソル位置
let &stl.='| %{&filetype} %{empty(&fenc)?&enc:&fenc} %{get(g:LF,&ff)} %*' " ファイル情報

" タブライン
au ColorScheme * hi TabLine cterm=NONE ctermfg=250 ctermbg=236
au ColorScheme * hi TabLineSel cterm=bold ctermfg=235 ctermbg=114
au ColorScheme * hi TabLineFill cterm=NONE ctermfg=236 ctermbg=234
let TabColor={b->b.bufnr==bufnr('%')?(b.changed?'%#User1#':'%#TabLineSel#'):'%#TabLine#'} " 色（現在バッファか、差分）
let TabName={b->empty(b.name)?'[No Name]':fnamemodify(b.name,':t')} " ファイル名
let TabMark={b->b.changed?'*':''} " 変更マーク
let TabItem={_,b->g:TabColor(b).'%'.b.bufnr.'T '.g:TabName(b).g:TabMark(b).' '} " タブ1個分: 色、クリック位置、名前、マーク
let &tal="%!join(map(getbufinfo({'buflisted':1}),g:TabItem),'').'%#TabLineFill#'" " 全バッファを並べる

" 色定義を再読み込みするため、スキーム適用を後で実施
colorscheme habamax " デフォルトのカラースキームのうち、一番マシなもの

" ##### vim基本挙動を改善 #####
" 再度開いたとき、閉じた際にいた行に飛ぶ
au BufRead * if line("'\"") > 0 && line("'\"") <= line("$") | exe "norm g`\"" | en
" 行折り返しでも見た目上で1行ずつ移動
nn j gj
nn k gk
" スムーズなスクロール(C-u C-d C-b C-fをC-e C-yのリピートにする)
for [k,e,d] in [['u','y',25],['d','e',25],['b','y',15],['f','e',15]]
  exe printf('nn <silent><C-%s> :<C-u>cal timer_start(%d,{->feedkeys("\<lt>C-%s>","n")},{"repeat":%d})<CR>',k,d,e,600/d)
endfo
" マークのsign表示
for s:c in split('abcdefghijklmnopqrstuvwxyz', '\zs')
  cal sign_define('mk_'.s:c, #{text: s:c, texthl: 'WarningMsg'})
  exe printf('nn <silent>m%s m%s:<C-u>cal <SID>refresh()<CR>', s:c, s:c)
endfo
au BufWinEnter,BufEnter,TextChanged,InsertLeave,CursorHold * cal s:refresh()
fu! s:refresh() abort
  cal sign_unplace('mk', #{buffer: bufnr('%')}) " 現在バッファについてsignをクリアし、a-zのマークをsign付与しなおす
  cal map(filter(getmarklist(bufnr('%')), {_,m->m.mark=~#'^''[a-z]$'&&m.pos[1]>0}), {_,m->sign_place(0,'mk','mk_'.m.mark[1],bufnr('%'),#{lnum:m.pos[1]})})
endf
" ペア文字を自動追加、ペア文字押したら右に行く、ペア文字自動削除
ino ( ()<left>
ino [ []<left>
ino { {}<left>
ino <expr>) getline('.')[col('.')-1] == ")" ? "\<right>" : ")"
ino <expr>] getline('.')[col('.')-1] == "]" ? "\<right>" : "]"
ino <expr>} getline('.')[col('.')-1] == "}" ? "\<right>" : "}"
ino {<CR> {}<left><CR><Esc>O
ino <expr>` getline('.')[col('.')-1] == "`" ? "\<right>" : "``\<left>"
ino <expr>' getline('.')[col('.')-1] == "'" ? "\<right>" : "''\<left>"
ino <expr>" getline('.')[col('.')-1] == '"' ? "\<right>" : '""' . "\<left>"
ino <expr><BS> (len(getline('.'))>=col('.')&&match(["()", "[]", "{}", "``","''", '""'], getline('.')[col('.')-2:col('.')-1])!=-1)?(col('.')>1?"\<right>\<BS>\<BS>":"\<BS>"):"\<BS>"

" ##### 新規の挙動を追加 #####
" タブで5行カーソル移動
nn <Tab> 5j
nn <S-Tab> 5k
vn <Tab> 5j
vn <S-Tab> 5k
" バッファ移動/削除
nn <C-n> :bp<CR>
nn <C-p> :bn<CR>
nn <Space>x :bd<CR>
" 行ブロックを移動
nn <silent><C-j> :m+1<CR>
nn <silent><C-k> :m-2<CR>
vn <silent><C-j> :m '>+1<CR>gv
vn <silent><C-k> :m '<lt>-2<CR>gv
" ファジーファインダ
nn <Space>f :cal Pick()<CR>
fu! Pick() abort
  let cmd = 'git -c core.quotePath=false ls-files -co --exclude-standard 2>/dev/null'
  let all = systemlist(cmd . ' || find . -name ".?*" -prune -o -type f -print | cut -c3-')
  let [q, i, path] = ['', 0, '']
  bo 10new | setl bt=nofile bh=wipe noswf nonu nornu nolist nocuc cul scl=no
  wh 1
    let hit = (empty(q) ? all : matchfuzzy(all, q))[:99]
    sil %d _ | cal setline(1, hit) | cal cursor(i + 1, 1) | redr | ec '> ' . q
    let c = getcharstr()
    if c == "\<Esc>" | brea
    elsei c == "\<CR>" | let path = get(hit, i, '') | brea
    elsei c == "\<C-n>" || c == "\<Tab>" || c == "\<Down>" | let i = max([0, min([i + 1, len(hit) - 1])])
    elsei c == "\<C-p>" || c == "\<S-Tab>" || c == "\<Up>" | let i = max([i - 1, 0])
    el | let [q, i] = [c == "\<BS>" || c == "\<C-h>" ? strcharpart(q, 0, strchars(q) - 1) : q . c, 0]
    en
  endw
  clo
  if !empty(path) | exe 'e' fnameescape(path) | en
endf

