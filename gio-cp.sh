#!/bin/bash

# Thư mục local gốc
SOURCE_DIR="AmNhac5 WAV Lossless/Britney Spears - The Essential (2CD)"

# Thiết bị MTP đã mount bằng Nautilus
# gio mount -l
DEVICE_ID="SAMSUNG_SAMSUNG_Android_RF8RA01PMNE"
DEST_ROOT="mtp://$DEVICE_ID/SD card/AmNhac5 WAV Lossless/Britney Spears - The Essential (2CD)"

echo "🔍 Đang copy từ: $SOURCE_DIR"
echo "📥 Tới: $DEST_ROOT"

# Duyệt toàn bộ file mp3, theo alphabet
#find "$SOURCE_DIR" -type f -iname "*.mp3" | sort | while read -r file; do
find "$SOURCE_DIR" -type f | sort | while read -r file; do
    relpath="${file#$SOURCE_DIR/}"
    destpath="$DEST_ROOT/$relpath"

    #gio info "$destpath" | grep "size:  "  | awk '{print $2}'
    #exit
    src_size=$(stat -c%s "$file")
    dest_size=$(gio info "$destpath" 2>/dev/null | grep "size:  " | awk '{print $2}')

    if [[ "$src_size" == "$dest_size" ]]; then
        echo "⏩ Bỏ qua: $relpath (đã tồn tại và cùng size)"
        continue
    fi

    folder_path="$(dirname "$destpath")"

    if ! gio info "$folder_path" >/dev/null 2>&1; then
        echo "📁 Tạo thư mục đích: $folder_path"
        gio mkdir -p "$folder_path"
    fi

    echo "🎵 Copy: $relpath to $destpath ($src_size $dest_size)"
    gio copy "$file" "$destpath"
done

echo "✅ Đã copy xong toàn bộ file ${SOURCE_DIR} theo thứ tự alphabet."
echo "✅ Đã copy xong toàn bộ file ${SOURCE_DIR} theo thứ tự alphabet." > /tmp/copy2android.txt


