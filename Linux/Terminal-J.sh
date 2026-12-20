#!/bin/sh
printf '\033c\033]0;%s\a' Terminal-J
base_path="$(dirname "$(realpath "$0")")"
"$base_path/Terminal-J.x86_64" "$@"
