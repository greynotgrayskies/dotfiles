# Start Dropbox daemon in X11 desktop sessions.
if [ -n "$DISPLAY" ]; then
    dropbox start &
fi
