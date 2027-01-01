#!/bin/bash

set -euo pipefail

dx=(0 64 0 64)
dy=(0 0 64 64)
name=("up-left" "up-right" "down-left" "down-right")
mkdir -p split

for p in "fill" "in" "out" "horizontal" "vertical"
do
    for i in {0..3}
    do
        magick "$p".png \
               -crop "64x64+${dx[$i]}+${dy[$i]}" \
               -background none \
               -layers flatten \
               split/"${name[$i]}"-"$p".png
    done
done
