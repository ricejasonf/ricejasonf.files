# ricejasonf.files

Dotfiles for i3, urxvt and vim.

## Install

```sh
cp -r config/. ~/.config/
cp home/.xinitrc ~/
mkdir -p ~/.claude && cp -r home/.claude/. ~/.claude/
```

Vim 9.1.0327+ reads `~/.config/vim/vimrc` only when `~/.vimrc` and `~/.vim` do not exist, so remove those first.

Install the packages: `sudo pacman -S rxvt-unicode ttf-jetbrains-mono`.

## Layout

- `config/` mirrors `~/.config`.
- `home/` mirrors `~`.
