echo '🍺apt update'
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
curl -fL -o /tmp/nvim.tar.gz https://github.com
rm -rf /opt/nvim-linux-arm64
tar -C /opt -xzf /tmp/nvim.tar.gz
ln -sf /opt/nvim-linux-arm64/bin/nvim /usr/local/bin/nvim
rm /tmp/nvim.tar.gz

echo '🍺AstroNvimを入れる'
git clone --depth 1 https://github.com/AstroNvim/template ~/.config/nvim
rm -rf ~/.config/nvim/.git

vim -c PlugInstall
