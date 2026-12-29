#!/bin/bash
song=$(pgrep mpv)
if [ -z $song ]; then
  echo ""
else
  echo $(ps --no-headers -o cmd -p $song | cut -d " " -f 2 | cut -d "." -f2 | cut -d "/" -f3 | tr '_' ' ')
fi
