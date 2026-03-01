#!/bin/bash

# get the Primary Display
MONITOR=$(xrandr --query | grep " connected primary" | cut -d" " -f1)

# If there's no primary display, just grab the first one which shows up
if [ -z "$MONITOR" ]; then
    MONITOR=$(xrandr --query | grep " connected" | cut -d" " -f1 | head -n1)
fi

# Get the Monitors native res
RES=$(xrandr --query | grep -A1 "$MONITOR" | grep -oP '\d+x\d+(?=\s+\d+.\d+\*)' | head -n1)
WIDTH=$(echo $RES | cut -d'x' -f1)
HEIGHT=$(echo $RES | cut -d'x' -f2)

# Get the refresh rate
REFRESH=$(xrandr --query | grep -A1 "$RES" | grep -oP '\d+\.\d+(?=\*|\+)' | head -n1 | cut -d'.' -f1)



# 4. Launch Gamescope
gamescope -e -f -W "$WIDTH" -H "$HEIGHT" -r "$REFRESH" --filter fsr -- \
steam -gamepadui -steamos3 -steamdeck -noverifyupdate