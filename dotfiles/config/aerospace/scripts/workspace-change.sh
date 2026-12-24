#!/usr/bin/env bash

STATE="/tmp/aerospace_last_ws"

CURRENT="$AEROSPACE_FOCUSED_WORKSPACE"
[ -z "$CURRENT" ] && CURRENT=$(aerospace list-workspaces --focused)

LAST_WS=$(cat "$STATE" 2>/dev/null)
[ "$CURRENT" = "$LAST_WS" ] && exit 0

echo "$CURRENT" >"$STATE"

sketchybar --trigger aerospace_workspace_change \
  FOCUSED_WORKSPACE="$CURRENT"
