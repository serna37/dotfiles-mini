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
nn j gj | nn k gk
" 行選択
nn vv ^v$h
" タブで5行移動
for m in ['n','v'] | exe m.'no <Tab> 5j' | exe m.'no <S-Tab> 5k' | endfor
" スムーズなスクロール
for [k,v,d] in [['u',0,25],['d',1,25],['b',0,15],['f',1,15]] | exe 'nn <silent><C-'.k.'> :<C-u>cal <SID>scroll('.v.','.d.')<CR>' | endfor
fu! s:scroll(v,d)
  let t=timer_start(a:d,{->feedkeys(a:v?"\<C-e>":"\<C-y>")},{'repeat':-1}) | cal timer_start(600,{->timer_stop(t)})
endf
" バッファ移動/削除
nn <silent><C-n> :<C-u>bp<CR> | nn <silent><C-p> :<C-u>bn<CR> | nn <silent><Space>x :<C-u>bd<CR>
" 再度開いたとき、閉じた際にいた行に飛ぶ
au BufRead * if line("'\"")>0&&line("'\"")<=line('$')|exe 'norm g`"'|endif

" ==================================
" 編集系
" ==================================
" ブロック移動
vno <C-j> "zx"zp`[V`] | vno <C-k> "zx<Up>"zP`[V`]
" ペア文字
for [o,c] in [['(',')'],['[',']'],['{','}'],['`','`'],["'",'"'],["'",''],['"','"']]
  if o!=c | exe 'ino '.o.' '.o.c."\<left>" | exe 'ino <expr>'.c.' getline(".")[col(".")-1]=="'.c.'"?"\<right>":"'.c.'"' | else | exe 'ino '.o.' '.o.o."\<left>" | endif
endfor
ino <expr><BS> (len(getline('.'))>=col('.')&&match(['()','[]','{}','``',"''",'""'],getline('.')[col('.')-2:col('.')-1])!=-1)?(col('.')>1?"\<right>\<BS>\<BS>":"\<BS>"):"\<BS>"
ino {<CR> {}<left><CR><Esc>O

" ==================================
" 外観系
" ==================================
" ステータスライン
au ColorScheme * for [i,c] in [[1,39],[2,114],[3,204],[4,180],[5,170]] | exe 'hi User'.i.' cterm=bold ctermfg=235 ctermbg='.c | endfor
let s:lf={'dos':'CRLF','unix':'LF','mac':'CR'} | let s:md={'i':'1* INSERT','n':'2* NORMAL','R':'3* REPLACE','c':'4* COMMAND','t':'4* TERMIAL','v':'5* VISUAL','V':'5* VISUAL',"\<C-v>":'5* VISUAL'}
fu! SetStatusLine()
  retu '%'.get(s:md,mode(),'5* SP').' %* %<%F%m%r%h%w%=%2* %p%% %l/%L %02v | %{&filetype} | %{&fenc!=""?&fenc:&enc} | '.s:lf[&ff].' %*'
endf
set statusline=%!SetStatusLine()
" タブライン
fu! SetTabLine()
  retu join(map(filter(range(1,bufnr('$')),'bufexists(v:val)&&buflisted(v:val)'),'("%".v:val."T ".(v:val==bufnr("%")?"%#TabLineSel#":"%#TabLine#").(empty(bufname(v:val))?"[No Name]":fnamemodify(bufname(v:val),":t")).(getbufvar(v:val,"&modified")?"*":"")." ")'),'').'%#TabLineFill#'
endf
set tabline=%!SetTabLine()

" ==================================
" 検索系
" ==================================
" ハイライト/クリア
au ColorScheme * hi Search cterm=bold ctermfg=16 ctermbg=153
nn <silent><Space>q :<C-u>noh<CR>
" 全ファイルからgrep
nn <silent><Space>g :<C-u>cal <SID>grep()<CR>
fu! s:grep()
  let q=input('grep> ',expand('<cword>'))
  exe 'vim /'.q.'/gj '.(system('git status')=~'fatal'?'** **/.':join(split(system('git ls-files'))))
  echo 'Quickfix移動:cn cp'
endf
nn <silent>cn :<C-u>cn<CR> | nn <silent>cp :<C-u>cp<CR>

" プラグイン fzfでのファイラ
cal plug#begin() | Plug 'junegunn/fzf' | Plug 'junegunn/fzf.vim' | cal plug#end()
nn <silent><Space>f :cal execute((system('git rev-parse --is-inside-work-tree')=~'fatal'?'Files':'GFiles'))<CR>
nn <silent><Space>b :Buffers<CR> | nn <silent><Space>h :History<CR>
