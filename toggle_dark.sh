#!/bin/bash
if [ -f ~/.local/state/mango/light ]; then
  rm ~/.local/state/mango/light
  wal -w -n --cols16 --contrast 3.5
else
  touch ~/.local/state/mango/light
  wal -l -w -n --cols16 lighten
fi

sleep .5
"$HOME/.config/mango/change_mango.py"
mmsg -d reload_config
walogram
