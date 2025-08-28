# Scripts
Here has some of my personal scripts. for execute then do:
```sh
chmod +x script_name.sh && ./script_name.sh
```

A little bit of documentation below.

## table of contents
- [bash](#bash)
    - [install.sh](#install.sh)
    - [shmux](#shmux)
    - [minimal-search.sh](#minimal-search.sh)
    - [search.sh](#search.sh)
- [fish](#fish)
    - [v.sh](#v.sh)
    - [cs.sh](#cs.sh)

## bash

### install.sh
simple script for reinstalling my system.
receive some flags:
- --systemd : enable docker and mpd using sytemctl.
- --setup-yay : download and setup the aur-helper yay.
- --bspwm-basics : install bspwm, sxhkd, rofi, ghostty and dunst.
- --zen=path : install zen browser on the specified path.

### shmux
create a new tmux session on ~/projects, opening nvim in the first window and the shell in the second.
not receive parameters.

### minimal-search.sh
simply open a rofi menu and search on the web, the default $base_url is a localhost:9999, change for google if you want.

### search.sh
more powerful version of the anterior. if you open without arguments you see a rofi menu for choice the system engine, and after you can type your search.
if you an arguments, he will be the search name, without need to choice them on the menu.

## fish

### v.sh
basic script for aliases v for nvim . but no every time. if has a parameter nvim opening normally.

### cs.sh
script for search folders on ~/.config ~/projects and ~/doc. has some flags:
- -z : only enter in the specified folder, using zoxide.
- -n : receives a second parameter, create a folder in ~/projects/folder.
- -w : no open nvim in the folder.
