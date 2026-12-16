# vast-content

Nội dung (ảnh, nhạc) cho app Vast: những không gian gợi cảm giác bao la, dùng trước khi ngủ.
App đọc `catalog.json` từ:

```
https://raw.githubusercontent.com/phucF8/vast-content/master/catalog.json
```

Mọi đường dẫn trong catalog là đường dẫn tương đối tính từ gốc repo.

## Cấu trúc

```
catalog.json
spaces/
  <id>/
    1.jpg  2.jpg  ...   ← ảnh đầu tiên là ảnh bìa
    music.mp3
tool/check.dart         ← kiểm tra catalog trước khi push
```

## Thêm một không gian

1. Tạo thư mục `spaces/<id>/`, thả ảnh và nhạc vào.
2. Thêm một mục vào `spaces` trong `catalog.json`:

```json
{
  "id": "cathedral",
  "name": "Thánh đường",
  "question": "Điều gì vẫn còn ý nghĩa, khi mọi ồn ào của hôm nay đã lắng xuống?",
  "images": ["spaces/cathedral/1.jpg", "spaces/cathedral/2.jpg"],
  "audio": "spaces/cathedral/music.mp3",
  "credits": [
    {
      "file": "spaces/cathedral/1.jpg",
      "title": "Tên tác phẩm",
      "author": "Tác giả",
      "source": "https://link-trang-goc",
      "license": "CC0"
    }
  ]
}
```

3. Chạy kiểm tra rồi mới commit:

```
dart tool/check.dart
```

## Quy tắc nội dung

- **Mỗi file phải có một dòng `credits`**, ghi nguồn và giấy phép. Chỉ dùng CC0, Public Domain,
  hoặc CC BY (khi đó app phải hiện tên tác giả).
- Không dùng nhạc có bản quyền (Arvo Pärt, Max Richter, nhạc phim...).
- Ảnh: JPG, cạnh dài khoảng 2000–2500 px, dưới 1 MB nếu được.
- Nhạc: MP3/OGG khoảng 128 kbps. Mỗi file dưới 20 MB (GitHub chặn file trên 100 MB).
- `id` chỉ gồm chữ thường, số và dấu `-`, và không đổi sau khi đã phát hành
  (app dùng `id` để biết không gian nào đã tải).

## Nguồn gợi ý

- Tranh: Met Museum Open Access, Art Institute of Chicago (CC0), Wikimedia Commons
  (ví dụ Caspar David Friedrich, phạm vi công cộng).
- Vũ trụ: NASA Image and Video Library, ESA/Webb (kiểm tra điều khoản từng ảnh).
- Nhạc, âm thanh: Musopen, Free Music Archive (lọc CC0), Freesound (lọc CC0).
