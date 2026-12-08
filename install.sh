#!/usr/bin/env bash

function slink {
    ln -snf "$1" "$2"
    echo "linked '$1' to '$2'"
}

SCRIPT_PATH=$(realpath $0)
DIR=$(dirname $SCRIPT_PATH)
CONFIG="$HOME/.config"

declare -a home=(
    [0]='bash/.bashrc'
    [1]='wezterm/.wezterm.lua'
)
declare -a config=(
    [0]=clangd
    [1]=kanata
    [2]=kitty
    [3]=nvim
    [4]=fastfetch
    [5]=tmux
    [6]=sway
    [7]=scripts
    [8]=doom
)

for i in "${home[@]}"; do
    slink "$(realpath "$i")" "$HOME"
done

for i in "${config[@]}"; do
    dest_dir="$CONFIG/$i"
    full_path=$(realpath "$i")
    mkdir -p "$dest_dir"
    find "$full_path" -mindepth 1 -maxdepth 1 -exec ln -s -t "$dest_dir" -- {} + 2> /dev/null
done

mkdir -p "$CONFIG/Code - OSS/User"

for file in "Code - OSS/User/"*.json; do
    [[ -f "$file" ]] || continue
    slink "$(realpath "$file")" "$CONFIG/Code - OSS/User"
done
