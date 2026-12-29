#!/bin/bash
PLAYER=$1
handle_pkill() {
  exit 0
}
rand() {
  song=$(($RANDOM % ${#songs[@]}))
  $PLAYER "./songs/${songs[$song]}"
  exit_status=$(echo $?)
  if [[ $exit_status -eq 4 ]]; then
    handle_pkill
  fi
}
album() {
  while [ -z "$album" ]; do
    album=$(printf '%s\n' "${albums[@]}" | rofi -dmenu -i -p 'Chosse an album: ') || exit
  done
  songs=$(cat ./albums/$album)
  for song in $songs; do
    $PLAYER "./songs/$song"
    exit_status=$(echo $?)
    if [[ $exit_status -eq 4 ]]; then
       handle_pkill
    fi
  done
}

album_loop(){
  while [ -z "$album" ]; do
    album=$(printf '%s\n' "${albums[@]}" | rofi -dmenu -i -p 'Chosse an album: ') || exit
  done
  declare -a songs
  songsls=$(cat ./albums/$album)
  for value in $songsls; do
    songs+=($value)
  done
  
  while [ true ]; do
	  rand songs
  done

}


selects() {
  while [ -z "$song" ]; do
    song=$(printf '%s\n' "${songs[@]}" | rofi -dmenu -i -p 'Choose a song: ') || exit
  done
  $PLAYER "./songs/$song"
}
loop() {
  while [ -z "$song" ]; do
    song=$(printf '%s\n' "${songs[@]}" | rofi -dmenu -i -p 'Choose a song: ') || exit
  done
  while [ true ]; do
    $PLAYER "./songs/$song"
    exit_status=$(echo $?)
    echo $exit_status
    if [[ $exit_status -eq 4 ]]; then
      handle_pkill
    fi
  done
}
rand_loop() {
  while [ true ]; do
	  rand songs
  done
}
cd ~/Music/
declare -a options=(
  "Random"
  "Album"
  "Album Loop"
  "Select"
  "Loop"
  "Random Loop"
  "Stop"
)
declare -a songs
declare -a albums
songsls=$(ls ./songs)
albumsls=$(ls ./albums)
for value in $songsls; do
  songs+=($value)
done
for value in $albumsls; do
  albums+=($value)
done
while [ -z "$option" ]; do
  option=$(printf '%s\n' "${options[@]}" | rofi -dmenu -i -p 'Select: ') || exit
done
case $option in
"Random")
	rand songs
  ;;
"Random Loop")
  rand_loop
  ;;
"Select")
  selects
  ;;
"Loop")
  loop
  ;;
"Album")
  album
  ;;
"Album Loop")
  album_loop
  ;;
"Stop")
  pkill mpv
  ;;
*)
  echo "Error"
  ;;
esac
