#!/bin/sh

set_mango_wallpaper() {
    old_pids="$(pgrep -x wbg)"
    setsid wbg -s "$WALLPAPER" >/dev/null 2>&1 &
    sleep 0.1
    [ -n "$old_pids" ] && kill $old_pids
}

printf "Setting wallpaper"

[ ! -f "$WALLPAPER" ] &&
    WALLPAPER="$(find ~/pictures/wallpapers/ -type f ! -path '*/.git/*' | shuf -n 1)"

case "$XDG_SESSION_TYPE" in
    x11)
        feh --no-fehbg --bg-scale "$WALLPAPER"
        exit
        ;;
    wayland)
        case "$XDG_CURRENT_DESKTOP" in
            mango) set_mango_wallpaper ;;
        esac
        ;;
esac
