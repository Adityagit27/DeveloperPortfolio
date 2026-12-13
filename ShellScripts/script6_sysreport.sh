#!/usr/bin/env bash
set -eu
echo 'CPU'; lscpu | grep -E '^(CPU\(s\)|Model name):' || true
echo 'Memory'; free -h
echo 'Disk'; df -h
echo 'Top processes'; ps -eo pid,comm,%cpu --sort=-%cpu | head -n 6
echo 'Uptime'; uptime
