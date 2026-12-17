echo '🍺パッケージをインストール'
sudo apt install -y vim git

echo '🍺bashrcをカスタム'
cat - << "EOF" >> ~/.bashrc
alias l='ls -AFGlihrt --color=auto'
alias rm='rm -i'
alias q='exit'
EOF

echo '🍺vim-plugとvimrcをダウンロード'
curl -fSsLo ~/.vim/autoload/plug.vim --create-dirs https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
curl -fSsLo ~/.vimrc https://raw.githubusercontent.com/serna37/dotfiles-mini/main/.vimrc

# unkernel.devのdebianだとneovim0.10で、lazy.nvimなどの要件を満たさない
# alpineだと0.12なので行ける
#echo '🍺AstroNvimを入れる'
#git clone --depth 1 https://github.com/AstroNvim/template ~/.config/nvim
#rm -rf ~/.config/nvim/.git

vim -c PlugInstall
