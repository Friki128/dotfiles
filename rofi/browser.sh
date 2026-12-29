#!/bin/bash
BROWSER="firefox"

mapfile -t options <~/rofi/browser_options.txt
declare -a types=(
  "public"
  "private"
)

while [ -z "$webpage" ]; do
  web=$(printf '%s\n' "${options[@]}" | rofi -dmenu -i -p 'Web: ') || exit
  webpage=$(echo "$web" | awk '{print $3}')
  private=$(echo "$web" | awk '{print $NF}')
done
if [ "$webpage" = "search" ]; then
  search=$(rofi -dmenu -i -p 'Search: ') || exit
  echo "$search"
  firefox "https://duckduckgo.com/?q=$search"
elif [[ "$webpage" = "add" ]]; then
  name=$(rofi -dmenu -i -p 'Name: ') || exit
  url=$(rofi -dmenu -i -p 'URL: ') || exit
  type=$(printf '%s\n' "${types[@]}" | rofi -dmenu -i -p 'Type: ') || exit
  echo "${name} - ${url} - ${type}" >>~/rofi/browser_options.txt
else
  if [ "$private" = "private" ]; then
    firefox --private-window "$webpage"
  fi
  if [ "$private" = "public" ]; then
    firefox "$webpage"
  fi
fi
