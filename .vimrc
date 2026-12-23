" ==================================
" 基本オプション
" ==================================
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

" ==================================
" 移動系
" ==================================
" 行折り返しでも見た目上で1行ずつ移動
nnoremap j gj
nnoremap k gk
" 行選択
nnoremap vv ^v$h
" タブで5行移動
nnoremap <Tab> 5j
nnoremap <S-Tab> 5k
vnoremap <Tab> 5j
vnoremap <S-Tab> 5k
" スムーズなスクロール
nnoremap <silent><C-u> :<C-u>cal <SID>scroll(0,25)<CR>
nnoremap <silent><C-d> :<C-u>cal <SID>scroll(1,25)<CR>
nnoremap <silent><C-b> :<C-u>cal <SID>scroll(0,15)<CR>
nnoremap <silent><C-f> :<C-u>cal <SID>scroll(1,15)<CR>
fu! s:scroll(vector,delta)
  let tid=timer_start(a:delta,{->feedkeys(a:vector?"\<C-e>":"\<C-y>")},{'repeat':-1})
  cal timer_start(600,{->timer_stop(tid)})
endf
" バッファ移動/削除
nnoremap <silent><C-n> :<C-u>bp<CR>
nnoremap <silent><C-p> :<C-u>bn<CR>
nnoremap <silent><Space>x :<C-u>bd<CR>
" 再度開いたとき、閉じた際にいた行に飛ぶ
au BufRead * if line("'\"")>0&&line("'\"")<=line("$")|exe "norm g`\""|endif

" ==================================
" 編集系
" ==================================
" ブロック移動
vnoremap <C-j> "zx"zp`[V`]
vnoremap <C-k> "zx<Up>"zP`[V`]
" ペア文字
inoremap ( ()<left>
inoremap [ []<left>
inoremap { {}<left>
inoremap ` ``<left>
inoremap ' ''<left>
inoremap " ""<left>
inoremap <expr>) getline('.')[col('.')-1] == ")" ? "\<right>" : ")"
inoremap <expr>] getline('.')[col('.')-1] == "]" ? "\<right>" : "]"
inoremap <expr>} getline('.')[col('.')-1] == "}" ? "\<right>" : "}"
inoremap <expr><BS> (len(getline('.'))>=col('.')&&match(["()", "[]", "{}", "``","''", '""'], getline('.')[col('.')-2:col('.')-1])!=-1)?(col('.')>1?"\<right>\<BS>\<BS>":"\<BS>"):"\<BS>"
inoremap {<CR> {}<left><CR><Esc>O

" ==================================
" 検索系
" ==================================
" ハイライト/クリア
au ColorScheme * hi Search cterm=bold ctermfg=16 ctermbg=153
nnoremap <silent><Space>q :<C-u>noh<CR>
" 全ファイルからgrep
nnoremap <silent><Space>g :<C-u>cal <SID>grep()<CR>
fu! s:grep()
  let tmp = input('grep> ', expand("<cword>"))
  exe "vim /".tmp."/gj ".(system('git status')=~'fatal'?'** **/.':join(split(system('git ls-files'))))
  echo "Quickfix移動:cn cp"
endf
nnoremap <silent>cn :<C-u>cn<CR>
nnoremap <silent>cp :<C-u>cp<CR>

" ==================================
" 外観系
" ==================================
" ステータスライン
au ColorScheme * hi User1 cterm=bold ctermfg=235 ctermbg=39
au ColorScheme * hi User2 cterm=bold ctermfg=235 ctermbg=114
au ColorScheme * hi User3 cterm=bold ctermfg=235 ctermbg=204
au ColorScheme * hi User4 cterm=bold ctermfg=235 ctermbg=180
au ColorScheme * hi User5 cterm=bold ctermfg=235 ctermbg=170
let LF={'dos':'CRLF','unix':'LF','mac':'CR'}
fu! SetStatusLine()
  let dict={'i':'1* INSERT','n':'2* NORMAL','R':'3* REPLACE','c':'4* COMMAND','t':'4* TERMIAL','v':'5* VISUAL','V':'5* VISUAL',"\<C-v>":'5* VISUAL'}
  retu '%'.(match(keys(dict),mode())!=-1?dict[mode()]:"5* SP").' %* %<%F%m%r%h%w%=%2* %p%% %l/%L %02v | %{&filetype} | %{&fenc!=""?&fenc:&enc} | %{LF[&ff]} %*'
endf
set statusline=%!SetStatusLine()
" タブライン
fu! SetTabLine()
  let s=''
  for b in range(1,bufnr('$'))
    if bufexists(b)&&buflisted(b)
      let n=empty(bufname(b))?'[No Name]':fnamemodify(bufname(b),':t')
      let m=getbufvar(b,'&modified')?'*':''
      let s.=(b==bufnr('%')?'%#TabLineSel#':'%#TabLine#').'%'.b.'T '.n.m.' '
    endif
  endfor
  retu s.'%#TabLineFill#'
endf
set tabline=%!SetTabLine()

" プラグイン fzfでのファイラ
cal plug#begin()
Plug 'junegunn/fzf'
Plug 'junegunn/fzf.vim'
cal plug#end()
nnoremap <silent><Space>f :cal execute((system('git rev-parse --is-inside-work-tree')=~'fatal'?'Files':'GFiles'))<CR>
nnoremap <silent><Space>b :Buffers<CR>
nnoremap <silent><Space>h :History<CR>
