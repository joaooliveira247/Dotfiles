#!/bin/bash

sleep 0.15

data=$(hyprctl activewindow -j)

class=$(jq -r ".initialClass" <<< "$data")

if [[ "$class" != "brave-browser" ]]; then
    exit 0
fi

fullScreenClient=$(jq -r ".fullscreenClient" <<< "$data")
address=$(jq -r ".address" <<< "$data")
state=$1


if [[ "$state" == "true" && "$fullScreenClient" -eq 0 ]];then
    hyprctl dispatch "hl.dsp.window.fullscreen_state({ internal = 0, client = 2, window = 'address:$address' })"
    exit 0
elif [[ "$state" == "false" && "$fullScreenClient" -eq 2 ]]; then
    hyprctl dispatch "hl.dsp.window.fullscreen_state({ internal = 0, client = 0, window = 'address:$address' })"
    exit 0
fi
