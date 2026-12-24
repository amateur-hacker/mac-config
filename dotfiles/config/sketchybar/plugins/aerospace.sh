#!/usr/bin/env bash
FOCUSED="${FOCUSED_WORKSPACE:-$(aerospace list-workspaces --focused)}"

OCCUPIED=" $(aerospace list-windows --all --format '%{workspace}' | sort -u | tr '\n' ' ')"

args=()
for sid in $(aerospace list-workspaces --all); do
  if [ "$sid" = "$FOCUSED" ]; then
    args+=(--set "space.$sid"
      background.color=0xff89b4fa
      label.color=0xff1e1e2e
      icon.drawing=on
      label.drawing=on
      background.drawing=on
      padding_left=2.5
      padding_right=2.5)
  elif [ "${OCCUPIED/ $sid /}" != "$OCCUPIED" ]; then
    args+=(--set "space.$sid"
      label.color=0xffcdd6f4
      icon.drawing=on
      label.drawing=on
      background.drawing=off
      padding_left=2.5
      padding_right=2.5)
  else
    args+=(--set "space.$sid"
      label.color=0xffcdd6f4
      icon.drawing=off
      label.drawing=off
      background.drawing=off
      padding_left=0
      padding_right=0)
  fi
done

sketchybar "${args[@]}"
