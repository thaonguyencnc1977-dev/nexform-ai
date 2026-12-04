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
5. Dùng nút xuất STL để tải lưới tam giác.

Lưu ý: đây là mẫu relief tạo theo tham số, chưa phải chức năng AI chuyển ảnh/văn bản thành mô hình điêu khắc.

## 3. Các định dạng cần kiểm định

| Định dạng | Trạng thái hiện tại |
|---|---|
| STL | Có mã xuất ASCII STL trong workspace; chưa xác nhận bằng phần mềm CAM/JDPaint hoặc máy CNC |
| 3MF | Chưa có bộ xuất được tích hợp và kiểm thử trong workspace |
| VSM (JDPaint) | Chưa có bộ đọc/ghi được xác minh |
| JDP | Chưa có bộ đọc/ghi được xác minh |
| ARTFROM (theo cách ghi tên người dùng yêu cầu) | Chưa có bộ đọc/ghi được xác minh; cần xác nhận định dạng/phiên bản phần mềm đích |

Không đổi phần mở rộng của STL thành 3MF, VSM, JDP hoặc ARTFROM. Việc đổi tên không chuyển đổi cấu trúc dữ liệu và có thể khiến phần mềm đích báo lỗi hoặc đọc sai.

## 4. Danh sách kiểm tra khi nghiệm thu file

- [ ] Phần mềm đích mở file mà không báo lỗi.
- [ ] Đơn vị và kích thước bao đúng với giá trị đã nhập.
- [ ] Mặt lưới không thủng, không có mặt đảo chiều bất thường.
- [ ] Độ nổi và các chi tiết được giữ nguyên.
- [ ] Màu/vật liệu được giữ nếu định dạng và phần mềm đích hỗ trợ.
- [ ] File được mở lại sau khi lưu/xuất, không chỉ kiểm tra tên file.
- [ ] Chạy thử trên bản sao hoặc phôi thử an toàn trước khi gia công thật.

## 5. Điều kiện để đánh dấu hỗ trợ một định dạng

Chỉ đánh dấu “đã hỗ trợ” sau khi có đặc tả hoặc thư viện phù hợp, bộ đọc/ghi thực sự, file mẫu hợp lệ và kiểm thử mở lại bằng phần mềm đích. Với định dạng độc quyền, cần file mẫu do người dùng cung cấp hoặc tài liệu kỹ thuật đáng tin cậy.
