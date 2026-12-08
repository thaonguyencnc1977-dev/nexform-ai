# NEXFORM AI — Hướng dẫn kiểm định bản thử nghiệm

> Tài liệu này mô tả đúng tình trạng mã nguồn hiện có. Đây chưa phải chứng nhận tương thích phần mềm CNC.

## 1. Mở bản thử nghiệm

1. Mở thư mục mã nguồn hoặc tải repository về máy.
2. Mở `index.html` bằng trình duyệt để xem trang chủ.
3. Chọn chức năng tạo mẫu để mở `workspace.html`.
4. `workspace.html` dùng Three.js từ CDN, vì vậy cần kết nối Internet để tải thư viện 3D.

Repository: https://github.com/thaonguyencnc1977-dev/nexform-ai

## 2. Thử bộ dựng 3D hiện có

1. Chọn mẫu relief có sẵn trong danh sách.
2. Nhập kích thước theo thứ tự rộng × dài × sâu (mm).
3. Điều chỉnh độ nổi và mật độ lưới.
4. Xoay, phóng to/thu nhỏ mô hình trong vùng xem trước.
5. Nhập tên mẫu và nhấn “Lưu mẫu”.
6. Quay về trang chủ, mở “Tài sản của bạn”, kiểm tra mẫu xuất hiện; nhấn “Mở” để nạp lại thông số hoặc “Xóa” để xóa khỏi danh sách của trình duyệt.
7. Nhấn “Tải STL cho JDPaint” để tải mô hình STL trung gian.
8. Trong JDPaint 5.21, chọn File → Import → 3D Model…, chọn loại STL File, nhập mô hình, kiểm tra kích thước rồi dùng chức năng Save/Save As của JDPaint để lưu dự án thành .JDP.

Lưu ý: tài sản đang lưu bằng localStorage trên trình duyệt hiện tại, chưa đồng bộ tài khoản/cloud; đây là quy trình nhập STL rồi lưu bằng JDPaint, không phải NEXFORM AI tự ghi trực tiếp định dạng .JDP.

Lưu ý: đây là mẫu relief tạo theo tham số, chưa phải chức năng AI chuyển ảnh/văn bản thành mô hình điêu khắc.

## 3. Các định dạng cần kiểm định

| Định dạng | Trạng thái hiện tại |
|---|---|
| JDP (JDPaint 5.21) | Chưa có bộ ghi .JDP trực tiếp. Có đường chuyển tiếp: NEXFORM xuất STL, người dùng nhập STL vào JDPaint 5.21 rồi lưu dự án bằng JDPaint. |

Không đổi phần mở rộng của định dạng khác thành `.JDP`. Việc đổi tên không chuyển đổi cấu trúc dữ liệu. NEXFORM AI chỉ được công bố xuất JDP sau khi file được JDPaint 5.21 mở lại thành công.

## 4. Danh sách kiểm tra khi nghiệm thu file

- [ ] Phần mềm đích mở file mà không báo lỗi.
- [ ] Đơn vị và kích thước bao đúng với giá trị đã nhập.
- [ ] Mặt lưới không thủng, không có mặt đảo chiều bất thường.
- [ ] Độ nổi và các chi tiết được giữ nguyên.
- [ ] Màu/vật liệu được giữ nếu định dạng và phần mềm đích hỗ trợ.
- [ ] File được mở lại sau khi lưu/xuất, không chỉ kiểm tra tên file.
- [ ] Chạy thử trên bản sao hoặc phôi thử an toàn trước khi gia công thật.

## 5. Điều kiện để đánh dấu hỗ trợ JDP

Chỉ đánh dấu “đã hỗ trợ” sau khi có đặc tả hoặc thư viện phù hợp, bộ đọc/ghi thực sự, file mẫu hợp lệ và kiểm thử mở lại bằng phần mềm đích. Với định dạng độc quyền, cần file mẫu do người dùng cung cấp hoặc tài liệu kỹ thuật đáng tin cậy.
