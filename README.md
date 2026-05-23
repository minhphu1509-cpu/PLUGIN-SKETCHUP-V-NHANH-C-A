# Vẽ Cửa Nhanh

Vẽ Cửa Nhanh là extension Ruby cho SketchUp để dựng cửa đi và cửa sổ tham số
từ các mặt ô cửa đã chọn.

Bản quyền tác giả: `PhuDong 0766771509`  
Zalo: <https://zalo.me/g/kodwgn037>

## Quy trình

1. Vẽ mặt chữ nhật của ô cửa đi hoặc cửa sổ trên model.
2. Chọn một hoặc nhiều mặt đó.
3. Chạy `Extensions > Vẽ Cửa Nhanh > Tạo cửa`.
4. Lọc thư viện, chọn mẫu, chỉnh thông số và bấm `Tạo cửa`.
5. Chọn cửa đã tạo rồi chạy `Sửa cửa` để cập nhật lại hình học.

Dialog có bản xem trước minh họa và nút `Xem trên mô hình` để tạo preview tạm
trong SketchUp. Khi chọn nhiều mặt, cùng một mẫu sẽ được tạo hàng loạt.

Nếu các nét vẽ đã chia một ô cửa thành nhiều mặt liền kề trên cùng mặt phẳng,
plugin sẽ gom chúng thành một layout. Các ô chạm đáy layout được dựng thành
cánh theo đúng bề rộng đã chia; các ô phía trên hoặc không chạm đáy được dựng
thành khung kính cố định. Ví dụ có thể vẽ 4 cánh dưới và một ô kính cố định
phía trên rồi chọn toàn bộ các mặt đó để tạo một cửa.

## Thư viện mẫu

Thư viện hiện có 70 mẫu:

- 13 mẫu cửa đi nhôm kính Xingfa.
- 12 mẫu cửa sổ nhôm kính Xingfa.
- 13 mẫu cửa đi gỗ.
- 12 mẫu cửa sổ gỗ.
- 7 mẫu cửa đi gỗ công nghiệp.
- 5 mẫu cửa sổ gỗ công nghiệp.
- 8 mẫu ô chớp/nan cho Xingfa, gỗ tự nhiên và gỗ công nghiệp.

Các mẫu bao phủ cửa 1 cánh, 2 cánh, 3 cánh, 4 cánh, 6 cánh, cửa mở quay,
cửa lùa, cửa xếp trượt, cánh kính, cánh pano, ô chớp và các biến thể chia đố.

## Hệ cấu tạo

Dialog có trường `Hệ cấu tạo`:

- `Nhôm Xingfa`: dùng khung/cánh profile thanh, ưu tiên khung kính hoặc ô chớp.
- `Gỗ tự nhiên`: dùng khuôn/cánh gỗ dày hơn, hỗ trợ pano và khung kính.
- `Gỗ công nghiệp`: dùng cánh phẳng, cánh có ô kính và ô chớp/nan.

Mỗi hệ tự áp ngưỡng khuôn/cánh tối thiểu và vật liệu tương ứng trong builder.
Material của khuôn, cánh và đố cũng đi theo hệ cấu tạo để tránh trộn màu nhôm
và gỗ trong cùng một cửa.
Để khớp profile chế tạo của một nhà cung cấp cụ thể, cần nhập catalogue hoặc
bảng kích thước profile của hệ đó vào bước phát triển tiếp theo.

## Tính năng

- Giao diện `HtmlDialog` tiếng Việt.
- Thay đổi thông số trong dialog sẽ cập nhật preview trên mô hình theo thời
  gian thực sau một khoảng debounce ngắn.
- Menu và toolbar cho tạo cửa, sửa cửa, đảo chiều dày và đổi hướng mở.
- Kích thước, gốc đặt và hướng mặt được lấy từ mặt ô cửa đang chọn.
- Có chế độ tạo theo hình chia ô để giữ kích thước từng cánh và khung kính cố
  định từ nét vẽ.
- Cửa đã tạo lưu thông số parametric và mã cửa ổn định.
- Có group con cho khuôn, cánh, đố, kính, chỉ cửa, phụ kiện và ký hiệu mở.
- Có preset Xingfa, gỗ tự nhiên và gỗ công nghiệp cho cửa đi, cửa sổ, ô chớp.
- Có hỗ trợ cơ bản cho mở quay, lùa và xếp trượt.
- Có tùy chọn gán tag và xuất bảng thống kê CSV.

Hình học hiện là mô hình kiến trúc nhanh. Profile theo hệ hãng, cắt lỗ tường
và chuyển động cánh thực tế cần được phát triển riêng nếu bản vẽ yêu cầu mức
chi tiết chế tạo.

## Cấu trúc file

```text
quick_door_drawer.rb
quick_door_drawer/
  icons/
  main.rb
  ui/
```

File `.rb` gốc đăng ký extension. Thư mục cùng tên chứa runtime, icon toolbar
và giao diện HTML.

## Cài đặt phát triển

1. Copy `quick_door_drawer.rb` và thư mục `quick_door_drawer` vào thư mục
   `Plugins` của SketchUp.
2. Khởi động lại SketchUp hoặc load file Ruby gốc từ Ruby Console.
3. Mở menu `Extensions > Vẽ Cửa Nhanh`.

Để cài qua Extension Manager, dùng gói `quick_door_drawer.rbz`.

## Quy tắc hình học

- Mỗi mặt được chọn phải có biên chữ nhật dựng đứng; các đỉnh thẳng hàng do
  đường chia ô tạo ra vẫn được chấp nhận.
- Mặt đứng của cửa bám theo mặt được chọn.
- Chiều dày phát triển theo normal của mặt; dùng `Đảo chiều dày` khi cần.
- Gốc cửa được suy ra từ góc trái dưới của mặt được chọn.
- Mỗi lần tạo hoặc sửa được bọc trong một operation để undo gọn.
