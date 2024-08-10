#!/bin/bash

bgs_dir="$HOME/.dotfiles/bgs"
bgs=("$bgs_dir"/*)
bg_count=${#bgs[@]}

random_i=$((RANDOM % bg_count))
new_bg="${bgs[$random_i]}"

feh --bg-fill "$new_bg"
