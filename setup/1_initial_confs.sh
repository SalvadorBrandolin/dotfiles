#!/bin/bash

set -e

source "$(dirname -- "$0")/common.sh"

print_title "Recreating the configuration folders structure and stowing"

USER="${USER:-$(whoami)}"

"$(dirname -- "$0")/stow.sh"

ask_reboot reboot
