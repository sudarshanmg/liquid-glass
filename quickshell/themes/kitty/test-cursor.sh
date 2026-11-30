#!/bin/sh
# Opens a throwaway kitty with the liquid-cursor debug shader.
# Hold a key (e.g. d) for a second, then let go, and watch the
# three squares in the top-left corner and the cursor.
exec kitty --class cursor-test \
  -o cursor_shape=block -o cursor_trail=1 -o "cursor_trail_decay=0.25 0.8" \
  -o cursor_trail_start_threshold=0 -o cursor=#ece5d8 \
  -o "custom_shaders=$HOME/.config/quickshell/themes/kitty/liquid-cursor-debug" \
  bash --norc --noprofile -i
