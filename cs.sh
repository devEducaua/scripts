#!/bin/env fish

if test "$argv[1]" = "-n"
    set dir "~/code/$argv[2]"
    mkdir -p $dir
    z $dir

    nvim
else
    if test "$argv[1]" = "-z"
        z ~/code
    else
        z $(fd . "/home/edu/projects" "/home/edu/doc" "/home/edu/.config" -t d -E "node_modules" -E ".git" -E "Proton" -E "gtk*" -E "heroic" -E "Bitwarden" -E "GIMP" -E "Electron" H -L | fzf --layout=reverse --style=minimal --height=30% --preview="tree -C {} --dirsfirst --filelimit=20")
        if test "$argv[1]" != "-w"
            nvim .
        end
    end
end
