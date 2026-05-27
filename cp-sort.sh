cd AmNhac
#source_files='/run/user/1000/gvfs/mtp:host=SAMSUNG_SAMSUNG_Android_RF8RA01PMNE/Internal storage/Documents/AmNhac'
find .  -type f | sort | while read -r file; do
    #fullpath="/run/user/1000/gvfs/mtp:host=SAMSUNG_SAMSUNG_Android_RF8RA01PMNE/SD card/AmNhac/$file"
    fullpath="../../SD card/AmNhac/$file"
    cleanpath="${fullpath//\/.\//\/}"
    echo "Copying: $file to $cleanpath"
    cp_path=$(dirname "$cleanpath")
    echo "Copying: $file to path $cp_path"
    mkdir -p "$cp_path"
    #cp --parents "$file" "/run/user/1000/gvfs/mtp:host=SAMSUNG_SAMSUNG_Android_RF8RA01PMNE/SD card/AmNhac"
    #cp --parents "$file" "$cleanpath"
    cp "$file" "$cleanpath"
done

