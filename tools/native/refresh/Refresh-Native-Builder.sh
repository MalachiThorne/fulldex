#!/usr/bin/env bash
set -euo pipefail

if [[ $# == 1 ]]; then
    app_dir=$1
elif command -v kdialog >/dev/null; then
    app_dir=$(kdialog --title "Choose your FullDex folder" --getexistingdirectory "$HOME")
elif command -v zenity >/dev/null; then
    app_dir=$(zenity --file-selection --directory --title="Choose your FullDex folder")
else
    printf 'Usage: bash %s /path/to/FullDex\n' "$0" >&2
    exit 2
fi

kit="${app_dir%/}/ds/builder/tools-linux/switch-kit"
if [[ ! -f "$kit/fulldex-switchkit.txt" || ! -f "$kit/switch.ld" ]]; then
    printf 'No installed FullDex Switch builder kit was found in that folder.\n' >&2
    exit 1
fi

backup=$(mktemp -d "${kit%/*}/switch-kit-old.XXXXXX")
mv -- "$kit" "$backup/switch-kit"
printf 'Builder cache moved to %s\nReopen FullDex and retry Put On My Switch.\n' "$backup"
