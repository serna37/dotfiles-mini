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
au ColorScheme * hi User1 cterm=bold ctermfg=235 ctermbg=39
au ColorScheme * hi User2 cterm=bold ctermfg=235 ctermbg=114
au ColorScheme * hi User3 cterm=bold ctermfg=235 ctermbg=204
au ColorScheme * hi User4 cterm=bold ctermfg=235 ctermbg=180
au ColorScheme * hi User5 cterm=bold ctermfg=235 ctermbg=170
let LF={'dos':'CRLF','unix':'LF','mac':'CR'}
let MODE={'i':'1* INSERT','n':'2* NORMAL','R':'3* REPLACE','c':'4* COMMAND','t':'4* TERMINAL','v':'5* VISUAL','V':'5* VISUAL',"\<C-v>":'5* VISUAL'}
" モード
let &stl ='%{%"%".get(g:MODE,mode(),"5* SP")%} %* '
" ファイル名と各種フラグ
let &stl.='%<%F%m%r%h%w'
" ここから右寄せ
let &stl.='%='
" カーソル位置
let &stl.='%2* %p%% %l/%L %02v '
" ファイル情報
let &stl.='| %{&filetype} | %{empty(&fenc)?&enc:&fenc} | %{get(g:LF,&ff)} %*'

" タブライン
" 色（現在のバッファかどうか）
let TabColor={b->b.bufnr==bufnr('%')?'%#TabLineSel#':'%#TabLine#'}
" ファイル名
let TabName={b->empty(b.name)?'[No Name]':fnamemodify(b.name,':t')}
" 変更マーク
let TabMark={b->b.changed?'*':''}
" タブ1個分: 色、クリック位置、名前、マーク
let TabItem={_,b->g:TabColor(b).'%'.b.bufnr.'T '.g:TabName(b).g:TabMark(b).' '}
" 全バッファを並べる
let &tal="%!join(map(getbufinfo({'buflisted':1}),g:TabItem),'').'%#TabLineFill#'"


" ##### vim基本挙動を改善 #####
" 再度開いたとき、閉じた際にいた行に飛ぶ
au BufRead * if line("'\"")>0&&line("'\"")<=line("$")|exe "norm g`\""|endif
" 行折り返しでも見た目上で1行ずつ移動
nn j gj
nn k gk
" スムーズなスクロール
for [k,e,d] in [['u','y',25],['d','e',25],['b','y',15],['f','e',15]]
  exe printf('nn <silent><C-%s> :<C-u>cal timer_start(%d,{->feedkeys("\<lt>C-%s>","n")},{"repeat":%d})<CR>',k,d,e,600/d)
endfor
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
" タブで5行移動
nn <Tab> 5j
nn <S-Tab> 5k
vn <Tab> 5j
vn <S-Tab> 5k
" バッファ移動/削除
nn <C-n> :<C-u>bp<CR>
nn <C-p> :<C-u>bn<CR>
nn <Space>x :<C-u>bd<CR>
" 行選択
nn vv ^v$h
" ブロック移動
nn <silent><C-j> :m+1<CR>
nn <silent><C-k> :m-2<CR>
vn <silent><C-j> :m '>+1<CR>gv
vn <silent><C-k> :m '<lt>-2<CR>gv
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
nn mn ]'
nn mp ['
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
    " 削除したマークの復活を防ぐ
    wv!
  en
  cal s:refresh()
endf
" easymotion
nn s :<C-u>cal <SID>emotion()<CR>
let s:keys=['s','w','a','d','j','k','h','l']|let s:all_combinations=[]
fu! s:gen_comb(str,k,M)" keysでM桁の文字列を全組み合わせ作る
    if a:k==a:M|cal add(s:all_combinations,a:str)|retu|endif" 桁満たした
    for ch in s:keys|cal s:gen_comb(a:str.ch,a:k+1,a:M)|endfor" keysの各要素を今のに追加して再帰
endf
fu! s:emotion()
  echohl User3|echom 'emotion'|echohl None|hi Wip ctermfg=166 cterm=bold
  let [c1,c2]=[nr2char(getchar()),nr2char(getchar())]" 入力を2文字とる
  let [sl,el,cl,cc,ctx]=[line('w0'),line('w$'),line('.'),col('.'),getline('w0','w$')]
  sil! exe 'e emotion'|setl buftype=nofile bufhidden=wipe nobuflisted" 偽のバッファを作る
  cal setline(1,range(1,el))|cal setline(sl,ctx)|cal cursor(sl+5,cc)|norm! zt|cal cursor(cl,cc)
  hi Base ctermfg=59|cal matchadd('Base','.',100)|redraw
  let pos=[]|for i in range(len(ctx))|let offset=0
    while 1|let m=matchstrpos(ctx[i],'\c\<'.c1.c2,offset)
      if empty(m[0])|break|endif|cal add(pos,#{line:i,col:m[1],key:''})" m[1] はマッチした開始列
      let offset=m[1]+1|endwhile|endfor
  let len=1|while pow(len(s:keys),len)<len(pos)|let len+=1|endwhile" 必要な桁数を知る
  let s:all_combinations=[]|cal s:gen_comb("",0,len)" 各posのキーを作る
  for i in range(len(pos))|let pos[i].key=s:all_combinations[i]|endfor
  for v in range(1,len)|let tmp=deepcopy(ctx)" キーの桁数分だけ
    for v in pos|let tmp[v.line]=strpart(tmp[v.line],0,v.col).(v.key).strpart(tmp[v.line],v.col+len(v.key))|endfor
    cal getmatches()->filter({_,v->match(['Wip'],v.group)!=-1})->map({_,v->matchdelete(v.id)})
    for v in pos|cal matchaddpos('Wip',[[v.line+1,v.col+1,len(v.key)]],105)|endfor
    cal setline(sl,tmp)|redraw" キーマップ表示とハイライトしバッファを更新
    let w=nr2char(getchar())" 入力でposを絞りkeyを更新
    let pos=filter(pos,{_,v->v.key=~'^'.w})->map({_,v->#{line:v.line,col:v.col,key:strpart(v.key,1)}})
  endfor
  b #|cal getmatches()->filter({_,v->match(['Wip','Base'],v.group)!=-1})->map({_,v->matchdelete(v.id)})
  if !empty(pos)|cal cursor(pos[0].line+1,pos[0].col+1)|endif" バッファ閉じて、カーソル移動
  echohl User1|echom 'emotion: fin'|echohl None" ハイライトとcursorは1-indexed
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
" デフォルトのカラースキームのうち、一番マシなもの
colorscheme habamax
