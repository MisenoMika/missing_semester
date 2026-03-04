#!/usr/bin/env bash
marco(){
    printf "%s""$PWD" > "$HOME/ysyx_shell/macro.log"
    printf "Saved '%s' to %s\n" "$PWD" "$HOME/ysyx_shell/macro.log"
}
polo(){
    local path
    path=$(cat "$HOME"/ysyx_shell/macro.log)
    cd "$path" || exit
}