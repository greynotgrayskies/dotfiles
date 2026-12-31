# Linux X11 desktop session settings.
if [ -n "$DISPLAY" ]; then
    setxkbmap -option caps:escape
fi
