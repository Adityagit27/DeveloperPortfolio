#!/usr/bin/env bash
n=${1:-10}
if (( n % 2 == 0 )); then echo Even; else echo Odd; fi
