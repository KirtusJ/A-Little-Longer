#!/bin/sh
set -eu
./H make src/rain.txt bench/rain.hb
./H code bench/rain.hb bench/rain.eh
./H run bench/rain.hb --allow functions --steps 6000000000 >bench/rain.wav
mv bench/rain.wav stage/Casement.wav
