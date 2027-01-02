" コーディング支援機能の拡張パック
" light版のvimrcに追加する前提

cal plug#begin()
Plug 'joshdick/onedark.vim'
Plug 'sheerun/vim-polyglot'
Plug 'airblade/vim-gitgutter'
Plug 'neoclide/coc.nvim', {'branch': 'release'}
"Plug 'puremourning/vimspector'
"Plug 'Exafunction/codeium.vim'
cal plug#end()

if !glob('~/.vim/plugged/onedark.vim')->empty()
  aug onedark_comment
    au!
    " コメント色
    au ColorScheme * hi Comment term=bold ctermfg=245 guifg=#5C6370
    " 背景なし
    au ColorScheme * hi Normal ctermbg=none
    " 行番号
    au ColorScheme * hi LineNr ctermfg=245
    au ColorScheme * hi CursorLineNr ctermfg=245
    " カーソル
    au ColorScheme * hi Visual ctermbg=230
    " 補完のマッチ行
    au ColorScheme * hi PmenuSel ctermfg=236 ctermbg=60
  aug END
  colorscheme onedark
endif

let g:coc_global_extensions = [
"\ 'coc-explorer',
"\ 'coc-fzf-preview',
"\ 'coc-snippets',
\ 'coc-vimlsp',
"\ 'coc-sh',
"\ 'coc-json',
"\ 'coc-sql',
"\ 'coc-html',
"\ 'coc-css',
\ 'coc-tsserver',
"\ 'coc-clangd',
"\ 'coc-pyright',
"\ 'coc-rust-analyzer',
"\ 'coc-go',
"\ 'coc-java',
\ ]
nn <silent><Space>d <Plug>(coc-definition)
nn <silent><Space>r <Plug>(coc-references)
nn <silent><Space>R <Plug>(coc-rename)
nn <silent><Space>F <Plug>(coc-format)
nn <silent><Space>, <Plug>(coc-diagnostic-next)
nn <silent><Space>. <Plug>(coc-diagnostic-prev)
nn <silent><Space>? :cal CocAction('doHover')<CR>
nn <silent><Space>l :<C-u>w<CR>:e!<CR>:echo 'Reload Buffer'<CR><Esc>

ino <silent><expr><C-j> coc#pum#visible() ? coc#pum#next(1) : '<C-j>'
ino <silent><expr><C-k> coc#pum#visible() ? coc#pum#prev(1) : '<C-k>'
ino <silent><expr><CR> coc#pum#visible() ? coc#pum#confirm() : pumvisible() ? '<C-y>' : '<CR>'

"let g:vimspector_base_dir=$HOME.'/.vim/plugged/vimspector'
"let g:vimspector_install_gadgets = ["vscode-js-debug"]
"let g:vimspector_enable_mappings = 'VISUAL_STUDIO'
"let g:vimspector_log_file = '$HOME/vimspector.log'
"let g:vimspector_log_level = 'TRACE'
"let g:vimspector_sign_priority = {
"            \'vimspectorBP':          99,
"            \'vimspectorBPCond':      99,
"            \'vimspectorBPLog':       99,
"            \'vimspectorBPDisabled':  99,
"            \'vimspectorNonActivePC': 99,
"            \'vimspectorPC':          999,
"            \'vimspectorPCBP':        999,
"            \ }
"nnoremap <F9> <Plug>VimspectorToggleBreakpoint
"nnoremap <S-F9> :<C-u>cal vimspector#ClearBreakpoints()<CR>
"nnoremap <F5> <Plug>VimspectorContinue
"nnoremap <S-F5> :VimspectorReset<CR>
"nnoremap <F4> <Plug>VimspectorRestart
"nnoremap <F10> <Plug>VimspectorStepOver
"nnoremap <F11> <Plug>VimspectorStepInto
"nnoremap <S-F11> <Plug>VimspectorStepOut
"nnoremap <F3> :<C-u>cal execute('VimspectorWatch '.expand('<cword>'))<CR>
"nnoremap <Space>_ <Plug>VimspectorBalloonEval


" codium認証のために以下URLへのアクセス
"https://www.codeium.com/profile?response_type=token&redirect_uri=vim-show-auth-token&state=a&scope=openid%20profile%20email&redirect_parameters_type=query
"let g:codeium_disable_bindings = 1
"ino <silent><C-n> <Cmd>call codeium#CycleCompletions(1)<CR>
"ino <silent><C-p> <Cmd>call codeium#CycleCompletions(-1)<CR>
"ino <script><silent><nowait><expr><C-i> codeium#Accept()
