# dotfiles-mini
unkernel向けに作った、最低限のdotfiles。

## 何を入れるか
- コマンド `git` `vim`
- 最低限のエイリアスを`bashrc`に追記
- `vim-plug`を導入
- 個人的なvim設定の最小構成`wright-pack.vim`
- プラグインは`fzf` `fzf.vim`のみ

## インストールコマンド
```sh
curl -fSsL https://raw.githubusercontent.com/serna37/dotfiles-mini/main/init.sh | sh
```

> [!TIP]
> jsをtampermonkeyに登録することで、unkernel.dev画面上でコピペできる

ガチの最低限
```vim
set fileformat=unix fileencoding=utf8 noswapfile nobackup noundofile hidden autoread clipboard+=unnamed background=dark showcmd list listchars=tab:»-,trail:-,eol:↲,extends:»,precedes:«,nbsp:% number relativenumber signcolumn=yes scrolloff=5 cursorline cursorcolumn ruler laststatus=2 showtabline=2 notitle splitright virtualedit=all whichwrap=b,s,h,l,<,>,[,],~ backspace=indent,eol,start showmatch matchtime=3 autoindent smarttab shiftwidth=4 tabstop=4 expandtab wildmenu wildchar=<Tab> wildmode=full complete=.,w,b,u,U,k,kspell,s,i,d,t completeopt=menuone,noinsert,preview incsearch hlsearch ignorecase smartcase shortmess-=S belloff=all ttyfast regexpengine=0 foldmethod=marker foldlevel=1|let &titleold=getcwd()|syntax on|filetype plugin on|au QuickFixCmdPost *grep* cwindow|colorscheme habamax
```

## 関連
Mac向けzsh潤沢設定はこちら [serna37/dotfiles](https://github.com/serna37/dotfiles)
