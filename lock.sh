#!/bin/bash

kitty --title lock-hyfetch \
      -e bash -c "tput civis; hyfetch; tput cup 0 0 ;sleep infinity" &

PID1=$!
 
kitty --title lock-cava \
      -e asciiquarium &

PID2=$!

xtrlock

kill "$PID1" "$PID2" 2>/dev/null

i3-msg workspace 1
