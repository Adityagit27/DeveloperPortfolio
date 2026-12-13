#!/usr/bin/env bash
set -eu
cd "$(dirname "$0")"
{
 echo '=== Operating system ==='; uname -srmo; cat /etc/os-release
 echo '=== CPU ==='; lscpu
 echo '=== Memory ==='; free -h
 echo '=== Storage ==='; df -h
 echo '=== Processes ==='; ps -eo pid,comm,%mem --sort=-%mem | head -n 11
 echo '=== Directory ==='; pwd; ls -la
 echo '=== Permissions ==='; ls -l collect.sh
} > system_profile.txt
cat system_profile.txt
