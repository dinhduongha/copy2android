# Giới thiệu

Copy 1 thư mục vào điện thoại/SDCard mà muốn giữ nguyên thứ tự thư mục, file theo cách thông thường sẽ bị lỗi:

- Thứ tự file copy không đúng. Ví dụ sắp xếp các file theo thứ tự ABC, sau khi copy vào SD thì thứ tự theo sector không đúng như vậy. Dẫn đến các máy MP3 player không play theo thứ tự.

- Cần phải giữ nguyên thứ tự folder, file.

- Giữ nguyên tên thư mục, tên file.

- Copy cả thư mục con

Copy bằng lệnh `cp` hay `adb` đều không hiệu quả.

# Giải pháp

Sử dụng `gio`.

## Cách dùng

Sửa `gio-cp.sh`:

- `SOURCE_DIR`: Thư mục gốc

- `DEST_ROOT`: Thư mục đích

- `DEVICE_ID`: ID thiết bị Android gắn vào máy tính. Dùng lệnh `gio mount -l`
