# Cycles through several webpages in fullscreen Chromium

# list of URLs to display
readarray -t URLS < urls.txt
INTERVAL=20
LOAD_WAIT=15

BROWSER=$(command -v chromium || command -v chromium-browser)
if [ -z "$BROWSER" ]; then
    echo "Chromium not found" >&2
    exit 1
fi

export DISPLAY="${DISPLAY:-:0}"

next_tab() {
    if [ -n "WAYLAND_DISPLAY" ] && command -v wtype >/dev/null; then
        wtype -M ctrl -k Tab -m ctrl # wayland
    else
        xdotool key ctrl+Tab # X11
    fi
}

# launch browser with URLs in each tab
"$BROWSER" --kiosk --noerrdialogs --diable-infobars \
    --disable-session-crashed-bubble --no-first-run --password-store=basic \
    "${URLS[@]}" &

sleep "$LOAD_WAIT"

while true; do
    sleep "$INTERVAL"
    next_tab
done
