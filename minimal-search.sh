#!/usr/bin/env bash

base_url="http://localhost:9999/search?q="

search=$(rofi -dmenu -i -p "Searching") || exit

[ -z "$search" ] && exit

xdg-open "$base_url$search"
