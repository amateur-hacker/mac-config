#!/bin/sh

if [ "$SENDER" = "front_app_switched" ]; then
  sketchybar --set "$NAME" label="$INFO"
elif [ "$SENDER" = "aerospace_workspace_change" ]; then
  FOCUSED="${FOCUSED_WORKSPACE:-$(aerospace list-workspaces --focused)}"

  FRONT_APP=$(aerospace list-windows --workspace "$FOCUSED" --format '%{app-name}' 2>/dev/null | head -n 1)
  if [ -z "$FRONT_APP" ]; then
    FRONT_APP="No Windows"
  fi
  sketchybar --set "$NAME" label="$FRONT_APP"
fi
