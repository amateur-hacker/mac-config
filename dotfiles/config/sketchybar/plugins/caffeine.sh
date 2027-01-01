#!/bin/sh

STATE_FILE="/tmp/caffeine_state"

if [ "$BUTTON" = "1" ]; then
  if pgrep -x caffeinate >/dev/null; then
    pkill -x caffeinate
    echo "off" >"$STATE_FILE"
  else
    caffeinate -dimsu &
    echo "on" >"$STATE_FILE"
  fi
fi

# Reflect the actual caffeinate process, not just the state file.
if pgrep -x caffeinate >/dev/null; then
  sketchybar --set "$NAME" icon="󰅶"
else
  sketchybar --set "$NAME" icon="󰛊"
fi
