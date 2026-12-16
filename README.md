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
  "version": 1,
  "name": "Thánh đường",
  "question": "Điều gì vẫn còn ý nghĩa, khi mọi ồn ào của hôm nay đã lắng xuống?",
  "intro": "Câu dẫn đầu buổi, app đọc bằng giọng máy (không bắt buộc).",
  "texts": ["Lời suy ngẫm hiện thưa trong buổi.", "Mỗi đoạn một chuỗi, xuống dòng bằng \n."],
  "images": ["spaces/cathedral/1.jpg", "spaces/cathedral/2.jpg"],
  "audio": ["spaces/cathedral/1.mp3", "spaces/cathedral/2.mp3"],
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

   `audio` là một danh sách phát (hoặc một đường dẫn nếu chỉ có một bài). App phát lần lượt,
   lặp lại từ đầu, và mờ dần khi chuyển bài. Tên bài trong app lấy từ `title` của dòng
   `credits` cùng file, nên mỗi bài nhạc nên có một dòng credits riêng.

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

## Sửa một không gian đã phát hành

App chỉ tải lại một không gian khi `version` của nó tăng. Mỗi lần đổi ảnh, nhạc, tên hoặc câu hỏi:

1. **Tăng `version` thêm 1.** Không tăng thì máy đã tải sẽ giữ bản cũ.
2. **Đặt tên file mới** (ví dụ `music-v2.mp3`, `1-v2.jpg`) thay vì ghi đè file cũ,
   để CDN hoặc bộ nhớ đệm không trả về file cũ. Xóa file cũ khỏi repo nếu không còn dùng.
3. Trong app, ô của không gian đó sẽ hiện biểu tượng cập nhật; chạm vào để tải bản mới.

## Nguồn gợi ý

- Tranh: Met Museum Open Access, Art Institute of Chicago (CC0), Wikimedia Commons
  (ví dụ Caspar David Friedrich, phạm vi công cộng).
- Vũ trụ: NASA Image and Video Library, ESA/Webb (kiểm tra điều khoản từng ảnh).
- Nhạc, âm thanh: Musopen, Free Music Archive (lọc CC0), Freesound (lọc CC0).
