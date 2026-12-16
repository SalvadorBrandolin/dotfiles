green=$'\033[32m'
normal=$'\033[0m'

print_title() {
    local separator="====================================================================="
    printf '%s\n' "$green" "$separator" "$1" "$separator" "$normal"
}

ask_reboot() {
    local answer
    printf '¿Reboot now? [Y/n] ' >&2
    read -r answer || return 1

    case "$answer" in
        ''|y|Y) "$@" ;;
        *) echo "No reboot." ;;
    esac
}
