" ファイル・バッファ・一時ファイル・クリップボード
set fileformat=unix fileencoding=utf8 noswapfile nobackup noundofile hidden autoread clipboard+=unnamed

" エディタ内の表示（行番号・カーソル・不可視文字・スクロール余白）
set number relativenumber signcolumn=yes scrolloff=5 cursorline cursorcolumn list listchars=tab:»-,trail:-,eol:↲,extends:»,precedes:«,nbsp:%

" 画面全体の枠・ステータス・ウィンドウ分割表示
set laststatus=2 showtabline=2 showcmd ruler notitle splitright

" カーソル移動・削除・カッコ対応
set virtualedit=all whichwrap=b,s,h,l,<,>,[,],~ backspace=indent,eol,start showmatch matchtime=3

" インデント・タブ／スペース
set autoindent smarttab shiftwidth=4 tabstop=4 expandtab

" コマンドライン補完・入力補完
set wildmenu wildchar=<Tab> wildmode=full complete=.,w,b,u,U,k,kspell,s,i,d,t completeopt=menuone,noinsert,preview

" 検索・一致表示
set incsearch hlsearch ignorecase smartcase shortmess-=S

" 通知音・端末描画・正規表現・折りたたみ
set belloff=all ttyfast regexpengine=0 foldmethod=marker foldlevel=1

" タイトル保持・シンタックス・ファイルタイプ・grep自動ウィンドウ
let &titleold=getcwd() | syntax on | filetype plugin on | au QuickFixCmdPost *grep* cwindow

" デフォルトのカラースキームのうち、一番マシなもの
colorscheme habamax

" タブで5行移動
nnoremap <silent><Tab> 5j
nnoremap <silent><S-Tab> 5k

" スムースなスクロール
nnoremap <silent><C-u> :<C-u>cal <SID>scroll(0,25)<CR>
nnoremap <silent><C-d> :<C-u>cal <SID>scroll(1,25)<CR>
nnoremap <silent><C-b> :<C-u>cal <SID>scroll(0,15)<CR>
nnoremap <silent><C-f> :<C-u>cal <SID>scroll(1,15)<CR>
fu! s:scroll(vector,delta)
    let tid=timer_start(a:delta,{->feedkeys(a:vector?"\<C-e>":"\<C-y>")},{'repeat':-1})
    cal timer_start(600,{->timer_stop(tid)})
endf

" プラグイン fzfでのファイラ
cal plug#begin()
Plug 'junegunn/fzf'
Plug 'junegunn/fzf.vim'
cal plug#end()
nnoremap <silent><Space>f :cal execute((system('git rev-parse --is-inside-work-tree')=~'fatal'?'Files':'GFiles'))<CR>
nnoremap <silent><Space>b :Buffers<CR>
nnoremap <silent><Space>h :History<CR>
