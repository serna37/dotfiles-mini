" ##### 基本オプション #####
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
let &stl.='%#StatusGit#%{system("git rev-parse --abbrev-ref HEAD 2>/dev/null")[:-2]}%{empty(system("git status --porcelain 2>/dev/null"))?"":"*"}%* ' " ブランチ"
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

" ##### vim基本挙動を改善 #####
" 再度開いたとき、閉じた際にいた行に飛ぶ
au BufRead * if line("'\"") > 0 && line("'\"") <= line("$") | exe "norm g`\"" | endif
" 行折り返しでも見た目上で1行ずつ移動
nn j gj|nn k gk
" スムーズなスクロール
for [k,e,d] in [['u','y',25],['d','e',25],['b','y',15],['f','e',15]]
  exe printf('nn <silent><C-%s> :<C-u>cal timer_start(%d,{->feedkeys("\<lt>C-%s>","n")},{"repeat":%d})<CR>',k,d,e,600/d)
endfor
" ペア文字を自動追加、ペア文字押したら右に行く、ペア文字自動削除
ino ( ()<left>|ino [ []<left>|ino { {}<left>
ino <expr>) getline('.')[col('.')-1] == ")" ? "\<right>" : ")"
ino <expr>] getline('.')[col('.')-1] == "]" ? "\<right>" : "]"
ino <expr>} getline('.')[col('.')-1] == "}" ? "\<right>" : "}"
ino {<CR> {}<left><CR><Esc>O
ino <expr>` getline('.')[col('.')-1] == "`" ? "\<right>" : "``\<left>"
ino <expr>' getline('.')[col('.')-1] == "'" ? "\<right>" : "''\<left>"
ino <expr>" getline('.')[col('.')-1] == '"' ? "\<right>" : '""' . "\<left>"
ino <expr><BS> (len(getline('.'))>=col('.')&&match(["()", "[]", "{}", "``","''", '""'], getline('.')[col('.')-2:col('.')-1])!=-1)?(col('.')>1?"\<right>\<BS>\<BS>":"\<BS>"):"\<BS>"

" ##### 新規の挙動を追加 #####
" タブで5行移動
nn <Tab> 5j|nn <S-Tab> 5k|vn <Tab> 5j|vn <S-Tab> 5k
" バッファ移動/削除
nn <C-n> :<C-u>bp<CR>|nn <C-p> :<C-u>bn<CR>|nn <Space>x :<C-u>bd<CR>
" 行選択
nn vv ^v$h
" ブロック移動
nn <silent><C-j> :m+1<CR>|nn <silent><C-k> :m-2<CR>
vn <silent><C-j> :m '>+1<CR>gv|vn <silent><C-k> :m '<lt>-2<CR>gv
" 検索マッチハイライト/クリア
au ColorScheme * hi Search cterm=bold ctermfg=16 ctermbg=153
nn <silent><Space>q :<C-u>noh<CR>
" 全ファイルからgrep（vimgrepコマンドのショートカット）
nn <silent><Space>g :<C-u>exe "vim /".input('grep> ', expand("<cword>"))."/gj ".(system('git status')=~'fatal'?'** **/.':join(split(system('git ls-files'))))<CR>
" vimのマーク機能を使いやすく。自動文字選定、マークトグル、sign表示
let s:letters = split('abcdefghijklmnopqrstuvwxyz', '\zs')
let s:marks = {-> filter(getmarklist(bufnr('%')) + getmarklist(), {_, m -> m.mark =~# "^'\\a$"})}
let s:local = {-> filter(s:marks(), {_, m -> m.pos[0] == bufnr('%')})}
for s:c in s:letters
  cal sign_define('mk_'.s:c, #{text: s:c, texthl: 'WarningMsg'})
  exe printf('nn <silent>m%s m%s:<C-u>cal <SID>refresh()<CR>', s:c, s:c)
endfo
nn <silent>mm :<C-u>cal <SID>toggle()<CR>
aug mk_sign
  au!
  au BufWinEnter,BufEnter,TextChanged,InsertLeave,CursorHold * cal s:refresh()
aug END
fu! s:refresh() abort
  cal sign_unplace('mk', #{buffer: bufnr('%')})
  for m in s:local()
    cal sign_place(0, 'mk', 'mk_'.m.mark[1], m.pos[0], #{lnum: m.pos[1]})
  endfo
endf
fu! s:toggle() abort
  let here = map(filter(s:local(), {_, m -> m.pos[1] == line('.')}), {_, m -> m.mark[1]})
  if empty(here)
    let used = map(s:marks(), {_, m -> m.mark[1]})
    let free = filter(copy(s:letters), {_, c -> index(used, c) < 0})
    exe empty(free) ? 'ec "mk: no free mark"' : 'norm! m'.free[0]
  else
    exe 'delm' join(here, '')
    wv! " 削除したマークの復活を防ぐ
  en
  cal s:refresh()
endf

" ##### プラグイン #####
" fzfでのファイラ
cal plug#begin()
Plug 'junegunn/fzf'
Plug 'junegunn/fzf.vim'
cal plug#end()
nn <silent><Space>f :cal execute((system('git rev-parse --is-inside-work-tree')=~'fatal'?'Files':'GFiles'))<CR>
nn <silent><Space>b :Buffers<CR>
nn <silent><Space>h :History<CR>
nn <silent><Space>s :BLines<CR>
nn <silent><Space>m :Marks<CR>

" ##### カラースキーム #####
" カラースキーム定義を再読み込みするため、スキーム適用は最後に実施
colorscheme habamax " デフォルトのカラースキームのうち、一番マシなもの
