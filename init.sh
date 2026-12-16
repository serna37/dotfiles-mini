echo "alias ll='ls -AFGlihrt --color=auto'" >> ~/.bashrc
echo "alias l='eza -abghHliS --git'" >> ~/.bashrc
sudo apt install -y git vim eza
curl -fSsLo ~/.vim/autoload/plug.vim --create-dirs https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
curl -fSsLo ~/.vimrc https://raw.githubusercontent.com/serna37/dotfiles-mini/main/.vimrc
vim -c PlugInstall
