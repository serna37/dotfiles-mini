echo '🍺パッケージをインストール'
sudo apt install -y vim git

echo '🍺bashrcにエイリアスを追加'
cat - << "EOF" >> ~/.bashrc
alias rm='rm -i'
alias l='ls -AFGlihrt --color=auto'
alias tree="pwd;find . -not -path '*/.*' | sort | sed '1d;s/^\.//;s/\/\([^/]*\)$/|--\1/;s/\/[^/|]*/|  /g'"
alias tree-all="pwd;find . | sort | sed '1d;s/^\.//;s/\/\([^/]*\)$/|--\1/;s/\/[^/|]*/|  /g'"
EOF

echo '🍺vim-plug、vim設定をダウンロード'
curl -fSsLo ~/.vim/autoload/plug.vim --create-dirs https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
curl -fSsLo ~/wright-pack.vim https://raw.githubusercontent.com/serna37/dotfiles-mini/main/wright-pack.vim
echo 'source ~/wright-pack.vim' >> ~/.vimrc

vim -c PlugInstall
