#!/bin/bash
set -euo pipefail

check_deps() {
    local missing=()
    command -v zenity  &>/dev/null || missing+=("zenity")
    command -v asusctl &>/dev/null || missing+=("asusctl")

    if [[ ${#missing[@]} -gt 0 ]]; then
        zenity --error \
            --title="ROG Power Switch — Missing Dependencies" \
            --text="The following packages are required but not found:\n\n  ${missing[*]}\n\nInstall them and try again." \
            2>/dev/null
        exit 1
    fi
}

apply_profile() {
    local mode="$1"
    local asusctl_profile charge_limit notify_text

    case "$mode" in
        Battery)
            asusctl_profile="Quiet"
            charge_limit=80
            notify_text="Battery mode applied.\nQuiet profile · 80% charge limit."
            ;;
        Balanced)
            asusctl_profile="Balanced"
            charge_limit=90
            notify_text="Balanced mode applied.\nBalanced profile · 90% charge limit."
            ;;
        Performance)
            asusctl_profile="Performance"
            charge_limit=100
            notify_text="Performance mode applied.\nPerformance profile · 100% charge."
            ;;
        *)
            exit 0
            ;;
    esac

    asusctl profile set "$asusctl_profile"
    asusctl battery limit "$charge_limit"

    zenity --info \
        --title="ROG Power Switch" \
        --text="$notify_text" \
        --timeout=4 \
        2>/dev/null
}

check_deps

choice=$(zenity --list \
    --title="ROG Power Switch" \
    --text="Select a power profile:" \
    --radiolist \
    --column="Select" --column="Mode" --column="Description" \
    TRUE  "Battery"     "Quiet profile · 80% charge limit" \
    FALSE "Balanced"    "Balanced profile · 90% charge limit" \
    FALSE "Performance" "Performance profile · 100% charge" \
    --height=280 --width=480 \
    2>/dev/null) || exit 0

apply_profile "$choice"
