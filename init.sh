echo '🍺git vimを入れる'
sudo apk add git vim
#sudo apt install git vim

echo '🍺llとlのエイリアスを登録'
echo "alias ll='ls -AFGlihrt --color=auto'" >> ~/.bashrc
echo "alias l='eza -abghHliS --git'" >> ~/.bashrc

echo '🍺vim-plugとvimrcをダウンロード'
curl -fSsLo ~/.vim/autoload/plug.vim --create-dirs https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
curl -fSsLo ~/.vimrc https://raw.githubusercontent.com/serna37/dotfiles-mini/main/.vimrc

echo '🍺AstroNvimを入れる'
git clone --depth 1 https://github.com/AstroNvim/template ~/.config/nvim
rm -rf ~/.config/nvim/.git

vim -c PlugInstall
