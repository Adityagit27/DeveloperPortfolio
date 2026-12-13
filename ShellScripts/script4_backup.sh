#!/usr/bin/env bash
set -eu
source_file=${1:-README.md}
mkdir -p backups
cp -- "$source_file" backups/
echo 'Backup complete'
