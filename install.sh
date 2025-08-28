#!/usr/bin/env bash

is_installed() {
  pacman -Qi "$1" &> /dev/null
}

is_group_installed() {
  pacman -Qg "$1" &> /dev/null
}

install() {
    local yay=$1
    shift
    local packages=("$@")
    local to_install=()

    for pkg in "${packages[@]}"; do
    if ! is_installed "$pkg" && ! is_group_installed "$pkg"; then
      to_install+=("$pkg")
    fi
    done

    if [ ${#to_install[@]} -ne 0 ]; then
    echo "Installing: ${to_install[*]}"
        if [ "$yay" = "true" ]; then
            yay -S --noconfirm "${to_install[@]}"
        else
            sudo pacman -S --noconfirm "${to_install[@]}"
        fi
    fi
}

zen="false"
bspwmbasics="false"
yay="false"
systemd="false"

for arg in "$@"; do
    case $arg in
        --systemd)
            systemd="true"
            ;;
        --setup-yay)
            yay="true"
            ;;
        --bspwm-basics)
            bspwmbasics="true"
            ;;
        --zen=*)
            path="${arg#*=}"
            [ -z "$path" ] && { echo "--zen need a path for the installation"; exit 1; }
            zen="true"
            ;;
        *)
            echo "INVALID ARGUMENT: $arg"
            ;;
    esac
done

logo() {
    cat << "EOF"
    ____  ____  _____ _____  __
   / __ \/ __ \/ ___//  _/ |/ /
  / /_/ / / / /\__ \ / / |   /
 / ____/ /_/ /___/ // / /   |
/_/    \____//____/___//_/|_|

    EOF
}

packages=(
    nvim
    tmux
    mpd
    rmpc
    fish
    zoxide
    ranger
    ueberzug
    bc
    qbittorrent
    btop
    flameshot
    gimp
    fzf
    fd
    7zip
    tar
    unzip
    zip
    mupdf
    pamixer
    wget
    glow
    feh
    yt-dlp
    ncdu
    mpv
    nodejs
    docker
    docker-compose
    git
    httpie
    ttf-cascadia-code-nerd
    ttf-cascadia-mono-nerd
    note-fonts-cjk
    awesome-terminal-fonts
    base-devel
)

bspwmbasicpackages=(
    bspwm
    sxhkd
    rofi
    ghostty
    dunst
)

clear
logo
echo "GITHUB REPO: https://github.com/devEducaua/dotfiles"

if [ "$zen" = "true" ]; then
    mkdir -p "$path"
    wget -O "$path/zen" https://github.com/zen-browser/desktop/releases/download/1.15b/zen.linux-x86_64.tar.xz
    cd "$path"
    tar -xvf zen.linux-x86_64.tar.xz 
fi

if [ "$yay" = "true" ]; then
    git clone https://aur.archlinux.org/yay.git
    cd yay
    makepkg -si
    rm -rf yay
fi

install "$yay" "${packages[@]}"

if [ "$bspwmbasics" = "true" ]; then
    install "$yay" "${bspwmbasicpackages[@]}"
fi

if [ "$systemd" = "true" ]; then
    sudo systemctl enable --now mpd
    sudo systemctl enable --now docker
else
    echo "REMEMBER: enable services like mpd and docker"
fi
