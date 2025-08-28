#!/usr/bin/env fish

# v -> nvim .
# v tanan -> nvim tanan

if test "$argv[1]" = null
    nvim .
else
    nvim "$argv"
end
