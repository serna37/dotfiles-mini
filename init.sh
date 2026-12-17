echo '🍺sudo apt update'
sudo apt update

echo '🍺ツールcurl tar ca-certificates git vim ezaをinstall'
sudo apt install -y curl tar ca-certificates git vim eza

echo '🍺llとlのエイリアスを登録'
echo "alias ll='ls -AFGlihrt --color=auto'" >> ~/.bashrc
echo "alias l='eza -abghHliS --git'" >> ~/.bashrc

echo '🍺vim-plugとvimrcをダウンロード'
curl -fSsLo ~/.vim/autoload/plug.vim --create-dirs https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
curl -fSsLo ~/.vimrc https://raw.githubusercontent.com/serna37/dotfiles-mini/main/.vimrc

echo '🍺Neovim v0.12.7 (arm64) のダウンロードと展開'
curl -fL -o /tmp/nvim.deb https://github.com
apt install -y /tmp/nvim.deb
rm /tmp/nvim.deb

echo '🍺AstroNvimを入れる'
git clone --depth 1 https://github.com/AstroNvim/template ~/.config/nvim
rm -rf ~/.config/nvim/.git

vim -c PlugInstall
