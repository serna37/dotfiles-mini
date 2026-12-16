# dotfiles-mini
unkernel向けdotfiles

以下コマンドをペーストしてvimを設定するだけ

```sh
curl -fSsLo ~/.vim/autoload/plug.vim --create-dirs https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
git clone --depth 1 https://github.com/serna37/dotfiles-mini
cp -f dotfiles-mini/.vimrc ~/.vimrc
```
