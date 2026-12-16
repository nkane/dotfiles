#!/usr/bin/env zsh
# Rename the current tmux window from inside a popup. Bound to prefix , in
# .tmux.conf. Prefilled with the current name; Enter saves, Ctrl-C cancels.
# The window is looked up here because display-popup does not expand #{...}
# formats in its command.

id=$(tmux display -p '#{window_id}')
n=$(tmux display -p -t "$id" '#W')
vared -p 'name: ' n && tmux rename-window -t "$id" -- "$n"
