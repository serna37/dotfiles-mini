# dotfiles-mini
unkernel向けに作った、最低限のdotfiles。
> [!NOTE]
> Mac向けzsh潤沢設定はこちら [serna37/dotfiles](https://github.com/serna37/dotfiles)

## 入れるもの
- コマンド `git` `vim`
- 最低限のエイリアスを`bashrc`に追記
- 個人的なvim設定の最小構成`wright-pack.vim`

```sh
curl -fSsL https://raw.githubusercontent.com/serna37/dotfiles-mini/main/init.sh | sh
```

> [!TIP]
> jsをtampermonkeyに登録することで、unkernel.dev画面上でコピペできる

## コピペ版

- bashrc
```bash
alias rm='rm -i'
alias l='ls -AFGlihrt --color=auto'
alias tree="pwd;find . -not -path '*/.*' | sort | sed '1d;s/^\.//;s/\/\([^/]*\)$/|--\1/;s/\/[^/|]*/|  /g'"
alias tree-all="pwd;find . | sort | sed '1d;s/^\.//;s/\/\([^/]*\)$/|--\1/;s/\/[^/|]*/|  /g'"
```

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

## 全部入りコピペ

```sh
read -rp "apt install -y git vim [y/n]: " ans
if [[ "$ans" == [yY] ]]; then
apt install -y git vim
fi
cat ~/.bashrc
echo "~/.bashrcを表示しました"
read -rp ".bashrcに設定を追記しますか？ [y/n]: " ans
if [[ "$ans" == [yY] ]]; then
cat - << "EOF" >> ~/.bashrc
alias rm='rm -i'
alias l='ls -AFGlihrt --color=auto'
alias tree="pwd;find . -not -path '*/.*' | sort | sed '1d;s/^\.//;s/\/\([^/]*\)$/|--\1/;s/\/[^/|]*/|  /g'"
alias tree-all="pwd;find . | sort | sed '1d;s/^\.//;s/\/\([^/]*\)$/|--\1/;s/\/[^/|]*/|  /g'"
EOF
fi
cat ~/.vimrc
echo "~/.vimrcを表示しました"
read -rp ".vimrcに設定を追記しますか？ [y/n]: " ans
if [[ "$ans" == [yY] ]]; then
cat - << "EOVIMF" >> ~/.vimrc
se nocp ff=unix fenc=utf8 noswf nobk noudf hid ar cb+=unnamed nu rnu scl=yes stal=2 ls=2 sc ru cul cuc so=5 list lcs=tab:»-,trail:-,eol:↲,extends:»,precedes:«,nbsp:% notitle spr bo=all ai sta sw=4 ts=4 et ve=all ww=b,s,h,l,<,>,[,],~ bs=indent,eol,start sm mat=3 cpt=.,w,b,u,U,k,kspell,s,i,d,t cot=menuone,noinsert,preview wmnu wc=<Tab> wim=full wop=pum is hls ic scs shm-=S|sy on|filet plugin on|exe 'au QuickFixCmdPost *grep* cw'|exe 'au ColorScheme * hi Search cterm=bold ctermfg=16 ctermbg=153|hi StatusLine cterm=NONE ctermfg=252 ctermbg=236|hi StatusLineNC cterm=NONE ctermfg=244 ctermbg=234|hi User1 cterm=bold ctermfg=235 ctermbg=39|hi User2 cterm=bold ctermfg=235 ctermbg=114|hi User3 cterm=bold ctermfg=235 ctermbg=204|hi User4 cterm=bold ctermfg=235 ctermbg=180|hi User5 cterm=bold ctermfg=235 ctermbg=170|hi StatusGit cterm=bold ctermfg=114 ctermbg=236|hi TabLine cterm=NONE ctermfg=250 ctermbg=236|hi TabLineSel cterm=bold ctermfg=235 ctermbg=114|hi TabLineFill cterm=NONE ctermfg=236 ctermbg=234'|let LF={'dos':'CRLF','unix':'LF','mac':'CR'}|let MODE={'i':'1* INSERT','n':'2* NORMAL','R':'3* REPLACE','c':'4* COMMAND','t':'4* TERMINAL','v':'5* VISUAL','V':'5* VISUAL',"\<C-v>":'5* VISUAL'}|let &stl='%{%"%".get(g:MODE,mode(),"5* SP")%} %* %#StatusGit#%{system("git rev-parse --abbrev-ref HEAD 2>/dev/null")[:-2]}%{empty(system("git status --porcelain 2>/dev/null"))?"":"*"}%* %<%F%m%r%h%w%=%2* %p%% %l/%L %02v | %{&filetype} %{empty(&fenc)?&enc:&fenc} %{get(g:LF,&ff)} %*'|let TabColor={b->b.bufnr==bufnr('%')?(b.changed?'%#User1#':'%#TabLineSel#'):'%#TabLine#'}|let TabName={b->empty(b.name)?'[No Name]':fnamemodify(b.name,':t')}|let TabMark={b->b.changed?'*':''}|let TabItem={_,b->g:TabColor(b).'%'.b.bufnr.'T '.g:TabName(b).g:TabMark(b).' '}|let &tal="%!join(map(getbufinfo({'buflisted':1}),g:TabItem),'').'%#TabLineFill#'"|colo habamax|exe 'au BufRead * if line("''\"")>0&&line("''\"")<=line("$")|exe "norm g`\""|en'|nn j gj|nn k gk|for [k,e,d] in [['u','y',25],['d','e',25],['b','y',15],['f','e',15]]|exe printf('nn <silent><C-%s> :<C-u>cal timer_start(%d,{->feedkeys("\<lt>C-%s>","n")},{"repeat":%d})<CR>',k,d,e,600/d)|endfo|let Refresh={->[sign_unplace('mk',#{buffer:bufnr('%')}),map(filter(getmarklist(bufnr('%')),{_,m->m.mark=~#'^''[a-z]$'&&m.pos[1]>0}),{_,m->sign_place(0,'mk','mk_'.m.mark[1],bufnr('%'),#{lnum:m.pos[1]})})]}|for c in split('abcdefghijklmnopqrstuvwxyz','\zs')|cal sign_define('mk_'.c,#{text:c,texthl:'WarningMsg'})|exe printf('nn <silent>m%s m%s:<C-u>cal g:Refresh()<CR>',c,c)|endfo|exe 'au BufWinEnter,BufEnter,TextChanged,InsertLeave,CursorHold * cal g:Refresh()'|ino ( ()<left>|ino [ []<left>|ino { {}<left>|ino <expr>) getline('.')[col('.')-1]==")"?"\<right>":")"|ino <expr>] getline('.')[col('.')-1]=="]"?"\<right>":"]"|ino <expr>} getline('.')[col('.')-1]=="}"?"\<right>":"}"|ino {<CR> {}<left><CR><Esc>O|ino <expr>` getline('.')[col('.')-1]=="`"?"\<right>":"``\<left>"|ino <expr>' getline('.')[col('.')-1]=="'"?"\<right>":"''\<left>"|ino <expr>" getline('.')[col('.')-1]=='"'?"\<right>":'""'."\<left>"|ino <expr><BS> (len(getline('.'))>=col('.')&&match(["()","[]","{}","``","''",'""'],getline('.')[col('.')-2:col('.')-1])!=-1)?(col('.')>1?"\<right>\<BS>\<BS>":"\<BS>"):"\<BS>"|nn <Tab> 5j|nn <S-Tab> 5k|vn <Tab> 5j|vn <S-Tab> 5k|nn <C-n> :bp<CR>|nn <C-p> :bn<CR>|nn <Space>x :bd<CR>|nn <silent><C-j> :m+1<CR>|nn <silent><C-k> :m-2<CR>|vn <silent><C-j> :m '>+1<CR>gv|vn <silent><C-k> :m '<lt>-2<CR>gv|nn <Space>f :cal Pick()<CR>|exe join(['fu! Pick() abort','let cmd = ''git -c core.quotePath=false ls-files -co --exclude-standard 2>/dev/null''','let all = systemlist(cmd . '' || find . -name ".?*" -prune -o -type f -print | cut -c3-'')','let [q, i, path] = ['''', 0, '''']','bo 10new | setl bt=nofile bh=wipe noswf nonu nornu nolist nocuc cul scl=no','wh 1','let hit = (empty(q) ? all : matchfuzzy(all, q))[:99]','sil %d _ | cal setline(1, hit) | cal cursor(i + 1, 1) | redr | ec ''> '' . q','let c = getcharstr()','if c == "\<Esc>" | brea','elsei c == "\<CR>" | let path = get(hit, i, '''') | brea','elsei c == "\<C-n>" || c == "\<Tab>" || c == "\<Down>" | let i = max([0, min([i + 1, len(hit) - 1])])','elsei c == "\<C-p>" || c == "\<S-Tab>" || c == "\<Up>" | let i = max([i - 1, 0])','el | let [q, i] = [c == "\<BS>" || c == "\<C-h>" ? strcharpart(q, 0, strchars(q) - 1) : q . c, 0]','en','endw','clo','if !empty(path) | exe ''e'' fnameescape(path) | en','endf'],"\n")
EOVIMF
fi
echo "shellを再起動します"
exec $SHELL -l
echo "このメッセージが表示されている場合、exec \$SHELL -lが失敗しました。"
```
