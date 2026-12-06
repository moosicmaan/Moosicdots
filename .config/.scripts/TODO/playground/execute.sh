#!/usr/bin/env bash

program=("$@")
printf 'Starting %s\n' "${program[0]}"
"${program[@]}"
