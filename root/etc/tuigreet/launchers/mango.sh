#!/bin/sh

export XDG_SESSION_TYPE=wayland
# Mango sets XDG_CURRENT_DESKTOP itself.

exec zsh --login -c 'uwsm start mango'
