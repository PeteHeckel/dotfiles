#!/bin/bash

t0=${EPOCHREALTIME/./}
eval "$PROMPT_COMMAND"
: "${PS1@P}"
t1=${EPOCHREALTIME/./}

us=$((t1 - t0))
printf "Prompt draw time: %d.%03d ms\n" $((us / 1000)) $((us % 1000))
