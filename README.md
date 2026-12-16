# dotfiles-mini
unkernel向けdotfiles

vim-plugとvimrcを入れるだけ。設定もプラグインも検索閲覧系のみで最小限。

```sh
alias l='ls -AFGlihrt --color=auto'
apt install -y git vim
curl -fSsLo ~/.vim/autoload/plug.vim --create-dirs https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
curl -fSsLo ~/.vimrc https://raw.githubusercontent.com/serna37/dotfiles-mini/main/.vimrc
vim -c PlugInstall
```
