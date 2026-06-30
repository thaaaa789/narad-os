#!/bin/bash
echo "This is GUI Mode!"
sleep 2

#!/bin/bash
# เพิ่มบรรทัดพวกนี้เข้าไปเพื่อให้มันค้างหน้าจอรอรับคำสั่ง
while true; do
    echo "--- GUI MODE ACTIVE ---"
    echo "Press 1 for Sound, q for quit"
    read -p "> " choice
    
    case $choice in
        1) 
            mpg123 ~/Music/SoundBoard/sound1.mp3 & 
            ;;
        q) 
            echo "Closing GUI..."
            exit 0 
            ;;
    esac
done
