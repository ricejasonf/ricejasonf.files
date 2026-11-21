#!/bin/sh

# Run the distro's session setup scripts.
if [ -d /etc/X11/xinit/xinitrc.d ]; then
  for f in /etc/X11/xinit/xinitrc.d/?*.sh; do
    [ -x "$f" ] && . "$f"
  done
  unset f
fi

# Load urxvt extensions from the XDG config directory.
export URXVT_PERL_LIB="$HOME/.config/urxvt/ext"

# Load X resources.
xrdb -merge "$HOME/.config/X11/Xresources"
exec i3
