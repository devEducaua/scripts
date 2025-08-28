#!/usr/bin/env bash

base_url=""

discover_method() {
    if [ -z "$1" ]; then
        choice=$(echo -e "searxng\ngithub\nyoutube\nwikipedia\ndicio\nlast.fm\ndumb\nreddit\nletterboxd\n" | rofi -dmenu -i -p "engine:")
    else
        choice="$1"
    fi

    case "$choice" in
        *searxng*)
            base_url="http://localhost:9999/search?q="
            ;;
        *github*)
            base_url="https://github.com/search?q="
            ;;
        *youtube*)
            base_url="https://youtube.com/results?search_query="
            ;;
        *dicio*)
            base_url="https://www.dicio.com.br/pesquisa.php?q="
            ;;
        *wikipedia*)
            base_url="https://www.wikipedia.org/w/index.php?title=Special:Search&search="
            ;;
        *last.fm*)
            base_url="https://last.fm/search?q="
            ;;
        *dumb*)
            base_url="https://dm.vern.cc/search?q="
            ;;
        *reddit*)
            base_url="https://reddit/search/?q="
            ;;
        *letterboxd*)
            base_url="https://letterboxd.com/search/"
            ;;
        *)
            exit 1;
            ;;
    esac
}

discover_method $1

search=$(rofi -dmenu -i -p "Searching") || exit

[ -z "$search" ] && exit

xdg-open "$base_url$search"
