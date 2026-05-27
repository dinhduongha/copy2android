#!/bin/bash

SOURCE_DIR="~/Music/AmNhac"
SOURCE_DIR="/run/user/1000/gvfs/mtp:host=SAMSUNG_SAMSUNG_Android_RF8RA01PMNE/Internal storage/Documents/AmNhac"
DEST_DIR="/sdcard/Music/AmNhac"
DEST_DIR="/run/user/1000/gvfs/mtp:host=SAMSUNG_SAMSUNG_Android_RF8RA01PMNE/SD card/AmNhac"

echo "🔍 Đang tìm file .mp3 trong $SOURCE_DIR..."
find "$SOURCE_DIR" -type f -iname "*.mp3" | sort | while read -r filepath; do
    relpath="${filepath#$SOURCE_DIR/}"
    destpath="$DEST_DIR/$relpath"

    echo "🎵 Copy: $relpath"

    # Tạo thư mục đích trên điện thoại nếu chưa có
    adb shell mkdir -p "$(dirname "$destpath")"

    # Copy từng file
    adb push "$filepath" "$destpath"
done

echo "✅ Đã copy xong toàn bộ file MP3 theo thứ tự alphabet."

