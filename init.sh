echo '🍺パッケージをインストール'
sudo apt install -y \
  vim \
  git \
  zsh \
  zsh-syntax-highlighting \
  zsh-autosuggestions \
  zsh-theme-powerlevel10k

curl -fSsLo ~/.p10k.zsh https://raw.githubusercontent.com/serna37/dotfiles-mini/main/.p10k.zsh
curl -fSsLo ~/.zshrc https://raw.githubusercontent.com/serna37/dotfiles-mini/main/.zshrc

echo '🍺vim-plugとvimrcをダウンロード'
curl -fSsLo ~/.vim/autoload/plug.vim --create-dirs https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
curl -fSsLo ~/.vimrc https://raw.githubusercontent.com/serna37/dotfiles-mini/main/.vimrc

# unkernel.devのdebianだとneovim0.10で、lazy.nvimなどの要件を満たさない
# alpineだと0.12なので行ける
#echo '🍺AstroNvimを入れる'
#git clone --depth 1 https://github.com/AstroNvim/template ~/.config/nvim
#rm -rf ~/.config/nvim/.git

vim -c PlugInstall
