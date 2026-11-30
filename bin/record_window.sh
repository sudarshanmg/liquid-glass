#!/usr/bin/env bash

OUTDIR="$HOME/Videos/recordings"
mkdir -p "$OUTDIR"

PIDFILE="/tmp/wf-recording.pid"

# If already recording → stop
if [ -f "$PIDFILE" ]; then
    kill "$(cat "$PIDFILE")"
    rm "$PIDFILE"
    notify-send "🎥 Recording stopped"
    exit 0
fi

# Select focused window geometry automatically
GEOM=$(slurp -f "%x,%y %wx%h")

FILENAME="$OUTDIR/rec-$(date +'%Y-%m-%d_%H-%M-%S').mp4"

wf-recorder -g "$GEOM" -f "$FILENAME" &
echo $! > "$PIDFILE"

notify-send "🎥 Recording started" "$FILENAME"

