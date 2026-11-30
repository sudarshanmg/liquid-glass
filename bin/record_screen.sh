#!/usr/bin/env bash
# Record the whole focused monitor (the one the cursor is on) with
# wf-recorder. Run again to stop. Saves to ~/Videos/recordings.

DIR="$HOME/Videos/recordings"
PID="/tmp/wfrec-screen.pid"
mkdir -p "$DIR"

# Already recording -> stop. SIGINT lets wf-recorder finish the file cleanly.
if [ -f "$PID" ] && kill -0 "$(cat "$PID")" 2>/dev/null; then
    kill -INT "$(cat "$PID")"
    rm -f "$PID"
    notify-send "Recording stopped" "Saved to ~/Videos/recordings"
    exit 0
fi
rm -f "$PID"

OUTPUT=$(hyprctl monitors -j | jq -r '.[] | select(.focused) | .name')
FILE="$DIR/rec-$(date +'%Y-%m-%d_%H-%M-%S').mp4"

wf-recorder -o "$OUTPUT" -f "$FILE" &
echo $! > "$PID"
notify-send "Recording screen" "$OUTPUT"
