read -rp "🍺パッケージをインストール [y/n]: " ans && [[ "$ans" == [yY] ]] && {
sudo apt install -y vim git
}

cat ~/.bashrc
echo ".bashrcを表示しました"
read -rp "🍺bashrcにエイリアスを追加 [y/n]: " ans && [[ "$ans" == [yY] ]] && {
cat - << "EOF" >> ~/.bashrc
alias rm='rm -i'
alias l='ls -AFGlihrt --color=auto'
alias tree="pwd;find . -not -path '*/.*' | sort | sed '1d;s/^\.//;s/\/\([^/]*\)$/|--\1/;s/\/[^/|]*/|  /g'"
alias tree-all="pwd;find . | sort | sed '1d;s/^\.//;s/\/\([^/]*\)$/|--\1/;s/\/[^/|]*/|  /g'"
EOF
}

cat ~/.vimrc
echo ".vimrcを表示しました"
read -rp "🍺vimrcに設定を追加 [y/n]: " ans && [[ "$ans" == [yY] ]] && {
echo '🍺wright-pack.vimをダウンロード'
curl -fSsLo ~/wright-pack.vim https://raw.githubusercontent.com/serna37/dotfiles-mini/main/wright-pack.vim
echo 'source ~/wright-pack.vim' >> ~/.vimrc
}
