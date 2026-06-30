#!/bin/bash

# Environment configuration for dialog to maintain a clean UI without external rc files
export DIALOGOPTS="--colors --shadow --backtitle 'SOUNDBOARD // NEON OS'"

# Set up directories
SCRIPT_DIR="$(dirname "$(readlink -f "$0")")"
SOUND_DIR="$SCRIPT_DIR/sounds"

# Auto-create sounds directory if missing
if [ ! -d "$SOUND_DIR" ]; then mkdir -p "$SOUND_DIR"; fi

while true; do
    # Load files
    files=("$SOUND_DIR"/*.mp3)
    
    # Check if files exist
    if [ ! -e "${files[0]}" ]; then
        dialog --msgbox "Please put your .mp3 files in the 'sounds' folder!" 8 50
        exit
    fi

    # Build menu
    menu_items=()
    for i in "${!files[@]}"; do
        filename=$(basename "${files[$i]}")
        menu_items+=($((i+1)) "\Z6$filename\Zn")
    done
    menu_items+=($(( ${#files[@]} + 1 )) "\Z1EXIT\Zn")

    # Display menu
    choice=$(dialog --title " LIBRARY " \
             --menu "Select a sound, Andy!" 20 60 10 "${menu_items[@]}" 2>&1 >/dev/tty)

    # Logic
    if [ "$choice" -eq $(( ${#files[@]} + 1 )) ]; then
        clear; exit
    elif [ -n "$choice" ]; then
        selected_file=$(basename "${files[$((choice-1))]}")
        (echo "100"; mpg123 -q "${files[$((choice-1))]}";) | \
        dialog --title " STATUS " --gauge "PLAYING // $selected_file" 6 50 100
    fi
done

#!/bin/bash
while true; do
    echo "1) Sound 1 | q) Back to Launcher"
    read -p "> " choice
    case $choice in
        1) mpg123 ~/Music/SoundBoard/sound1.mp3 & ;;
        q) break ;; # ออกจากลูปนี้ แล้วมันจะจบโปรแกรมไปเอง
    esac
done

