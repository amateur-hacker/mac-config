#!/bin/sh

case "$SENDER" in
  mouse.entered)
    sketchybar --set wifi popup.drawing=off --set battery popup.drawing=off --set "$NAME" popup.drawing=on
    exit 0
    ;;
  mouse.exited|mouse.exited.global)
    sketchybar --set "$NAME" popup.drawing=off
    exit 0
    ;;
esac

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

if [ -f "$STATE_FILE" ] && [ "$(cat "$STATE_FILE")" = "on" ]; then
  sketchybar --set "$NAME" icon="󰅶"
  sketchybar --set "$NAME.details" label="Off (Caffeine mode)" label.drawing=on icon.drawing=off
else
  sketchybar --set "$NAME" icon="󰛊"
  sketchybar --set "$NAME.details" label="On (Caffeine mode)" label.drawing=on icon.drawing=off
fi
