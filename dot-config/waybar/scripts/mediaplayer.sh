#!/bin/sh
##TODO truncate text over 100
#player_status=$(playerctl status 2>/dev/null)
#if [ "$player_status" = "Playing" ]; then
#  echo "$(playerctl metadata artist) - $(playerctl metadata title)"
#elif [ "$player_status" = "Paused" ]; then
#  echo " $(playerctl metadata artist) - $(playerctl metadata title)"
#fi

truncate_words() {
  awk -v limit=100 '{
        for (i = 1; i <= NF && i <= limit; i++) {
            printf "%s%s", (i > 1 ? " " : ""), $i
        }
        if (NF > limit) printf " ..."
        printf "\n"
    }'
}

player_status=$(playerctl status 2>/dev/null)
meta="$(playerctl metadata artist 2>/dev/null) - $(playerctl metadata title 2>/dev/null)"

case "$player_status" in
Playing)
  printf '%s\n' "$meta" | truncate_words
  ;;
Paused)
  printf ' %s\n' "$meta" | truncate_words
  ;;
esac
