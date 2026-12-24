#!/bin/sh

case "$SENDER" in
  mouse.entered)
    sketchybar --set wifi popup.drawing=off --set caffeine popup.drawing=off --set "$NAME" popup.drawing=on
    exit 0
    ;;
  mouse.exited|mouse.exited.global)
    sketchybar --set "$NAME" popup.drawing=off
    exit 0
    ;;
esac

PERCENTAGE="$(pmset -g batt | grep -Eo "\d+%" | cut -d% -f1)"
CHARGING="$(pmset -g batt | grep 'AC Power')"

if [ "$PERCENTAGE" = "" ]; then
  exit 0
fi

case "${PERCENTAGE}" in
  9[0-9]|100) ICON=""
  ;;
  [6-8][0-9]) ICON=""
  ;;
  [3-5][0-9]) ICON=""
  ;;
  [1-2][0-9]) ICON=""
  ;;
  *) ICON=""
esac

if [[ "$CHARGING" != "" ]]; then
  ICON=""
fi

# The item invoking this script (name $NAME) will get its icon and label
# updated with the current battery status
sketchybar --set "$NAME" icon="$ICON" label="${PERCENTAGE}%"

POWER_INFO=$(system_profiler SPPowerDataType 2>/dev/null)
HEALTH=$(echo "$POWER_INFO" | awk '/Maximum Capacity:/ {print $3; exit}')
CYCLES=$(echo "$POWER_INFO" | awk '/Cycle Count:/ {print $3; exit}')
if [ -n "$HEALTH" ] && [ -n "$CYCLES" ]; then
  sketchybar --set "$NAME.health" label="Health: $HEALTH" label.drawing=on icon.drawing=off
  sketchybar --set "$NAME.cycles" label="Cycle Count: $CYCLES" label.drawing=on icon.drawing=off
fi
