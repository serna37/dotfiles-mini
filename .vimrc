set fileformat=unix fileencoding=utf8 noswapfile nobackup noundofile hidden autoread clipboard+=unnamed background=dark showcmd list listchars=tab:»-,trail:-,eol:↲,extends:»,precedes:«,nbsp:% number relativenumber signcolumn=yes scrolloff=5 cursorline cursorcolumn ruler laststatus=2 showtabline=2 notitle splitright virtualedit=all whichwrap=b,s,h,l,<,>,[,],~ backspace=indent,eol,start showmatch matchtime=3 autoindent smarttab shiftwidth=4 tabstop=4 expandtab wildmenu wildchar=<Tab> wildmode=full complete=.,w,b,u,U,k,kspell,s,i,d,t completeopt=menuone,noinsert,preview incsearch hlsearch ignorecase smartcase shortmess-=S belloff=all ttyfast regexpengine=0 foldmethod=marker foldlevel=1|let &titleold=getcwd()|syntax on|filetype plugin on|au QuickFixCmdPost *grep* cwindow

cal plug#begin()
Plug 'rhysd/clever-f.vim'
Plug 'unblevable/quick-scope'
Plug 'haya14busa/vim-asterisk'
Plug 'vim-airline/vim-airline'
Plug 'joshdick/onedark.vim'
Plug 'sheerun/vim-polyglot'
Plug 'bronson/vim-trailing-whitespace'
Plug 'airblade/vim-gitgutter'
Plug 'junegunn/fzf'
Plug 'junegunn/fzf.vim'
cal plug#end()
let g:airline#extensions#tabline#enabled = 1
let g:coc_global_extensions = [
\ 'coc-explorer',
\ 'coc-fzf-preview',
"\ 'coc-vimlsp',
"\ 'coc-sh',
"\ 'coc-json',
"\ 'coc-sql',
"\ 'coc-html',
"\ 'coc-css',
"\ 'coc-tsserver',
\ 'coc-clangd',
"\ 'coc-pyright',
"\ 'coc-rust-analyzer',
"\ 'coc-go',
"\ 'coc-java',
\ ]
"nnoremap <silent><Space>e :CocCommand explorer --width 30<CR>
nnoremap <silent><Space>f :cal execute((system('git rev-parse --is-inside-work-tree')=~'fatal'?'Files':'GFiles'))<CR>