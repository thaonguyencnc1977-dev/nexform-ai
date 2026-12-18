# NEXFORM AI — Kế hoạch triển khai toàn dự án

## Nguyên tắc sản phẩm
- Xây sản phẩm có thao tác thật; không để nút giả hoặc thông báo thành công khi chưa thực hiện.
- Ưu tiên chất lượng bề mặt phù điêu mịn, nổi, sắc nét và đúng kích thước CNC.
- Đơn vị kích thước thống nhất mm; thứ tự nhập: rộng × dài × sâu.
- Giao diện tối xanh đen, điểm nhấn tím/xanh; tên sản phẩm thống nhất NEXFORM AI.
- Không công bố tương thích JDP nếu chưa mở thử tệp bằng JDPaint 5.21.
- Không tự tạo số dư, doanh thu, thanh toán hoặc xác thực giả.

## Phạm vi chức năng

### A. Trang chủ và tài khoản
- [x] Khung giao diện trang chủ.
- [x] Tìm kiếm công cụ trên trang chủ.
- [x] Danh sách tài sản cục bộ trong cùng trình duyệt (bản đầu).
- [ ] Đăng ký/đăng nhập thật, xác minh phiên, khôi phục tài khoản.
- [ ] Hồ sơ người dùng, phân quyền quản trị và nhật ký thao tác.
- [ ] Đồng bộ tài sản trên nhiều thiết bị.

### B. Tạo và chỉnh sửa thiết kế
- [x] Bộ dựng relief tham số thử nghiệm bằng Three.js.
- [x] Xem trước 3D, xoay, phóng to/thu nhỏ.
- [x] Nhập rộng × dài × sâu và độ nổi.
- [x] Xuất STL trung gian để nhập vào JDPaint 5.21.
- [x] Lưu cấu hình mẫu trên trình duyệt và mở lại.
- [ ] Tải ảnh đầu vào, xử lý ảnh và tạo height/depth map.
- [ ] AI chuyển ảnh/văn bản thành phù điêu; cần chọn và cấu hình dịch vụ AI phía máy chủ.
- [ ] Công cụ làm mịn, sửa vùng, tăng/giảm độ nổi, đối xứng, cắt/ghép và kiểm tra mesh.
- [ ] Các chế độ 2D cắt lọng, 3D phẳng, tượng/phù điêu và mẫu in 3D.
- [ ] Lưu dự án bền vững trên máy chủ.

### C. Định dạng tệp
- [x] STL ASCII trung gian cho luồng nhập JDPaint.
- [ ] JDP trực tiếp: chưa có đặc tả ghi tệp đáng tin cậy hoặc thư viện được xác minh.
- [ ] 3MF và các định dạng khác chỉ triển khai sau khi xác định lại phạm vi, thư viện và kiểm thử thực tế.
- [ ] Kiểm tra kích thước, manifold, normals, lưới hở và khả năng mở lại trong phần mềm đích.

**Quy trình JDP đã có căn cứ:** nhập STL qua File → Import → 3D Model… → chọn STL File; sau đó tái tạo lưới trong JDPaint. Đây là luồng nhập trung gian, không phải bộ xuất JDP trực tiếp.

### D. Cộng đồng và thương mại
- [ ] Chợ mẫu: đăng bán, tìm kiếm, xem trước, tải sau khi thanh toán.
- [ ] Người bán chọn phương thức nhận thanh toán được hệ thống hỗ trợ.
- [ ] Kết bạn, tìm theo tên/ID, nhắn tin.
- [ ] Thảo luận chung và góp ý công khai/ẩn danh.
- [ ] Điểm uy tín và báo cáo vi phạm.
- [ ] Không xây chức năng rút tiền.

### E. Điểm, gói dịch vụ và quản trị
- [ ] Sổ cái điểm giao dịch, chống cộng/trừ trùng và lịch sử không thể sửa âm thầm.
- [ ] Tích hợp cổng thanh toán thật; chỉ cộng số dư khi webhook đã xác minh.
- [ ] Gói dịch vụ và quy tắc điểm phải được kiểm thử bằng thời gian giả lập.
- [x] Đặc tả hủy gói trong 120 giờ: thu hồi ưu đãi và điểm còn lại phát sinh từ đúng giao dịch; điểm đã tiêu phải được đối soát riêng. Xem `SUBSCRIPTION_POLICY.md`.
- [ ] Triển khai backend thực thi hủy gói/thu hồi bằng sổ cái điểm, webhook thanh toán xác minh và kiểm thử idempotency.
- [ ] Bảng quản trị, phân quyền, lịch sử kiểm toán.
- [ ] Chỉ quản trị viên được xem nhật ký kiểm duyệt theo phân quyền.
- [ ] Không ghi nhận doanh thu từ lượt truy cập; chỉ ghi doanh thu đã xác nhận thực nhận.


### F. Tài khoản phụ huynh (Gmail mẹ) và tài khoản con
- [x] Ghi nhận đặc tả liên kết tài khoản phụ huynh–con; xem `PARENT_CHILD_ACCOUNTS.md`.
- [ ] Đăng ký/đăng nhập riêng cho từng tài khoản bằng email đã xác minh; Gmail chỉ là phương thức đăng nhập/liên hệ, không tự động xác định quan hệ mẹ–con.
- [ ] Phụ huynh gửi lời mời liên kết; tài khoản con xác nhận. Có quy trình xác minh và khôi phục khi mất quyền truy cập.
- [ ] Bảng phụ huynh hiển thị danh sách tài khoản con, trạng thái gói, số dư/biến động điểm tổng quát, thời lượng sử dụng và lịch sử giao dịch cần phê duyệt.
- [ ] Thiết lập giới hạn thời gian sử dụng và phê duyệt thanh toán/giao dịch trả phí của tài khoản con.
- [ ] Nhật ký hoạt động chỉ hiển thị dữ liệu cần thiết (đăng nhập, thay đổi gói, giao dịch, hành động quản lý); không cho phụ huynh đọc mật khẩu, email riêng, nội dung tin nhắn riêng hoặc tệp cá nhân của con theo mặc định.
- [ ] Tài khoản con có thể xem rõ những dữ liệu nào đang được chia sẻ; thay đổi/hủy liên kết phải có xác thực và thông báo cho cả hai bên.
- [ ] Phân quyền phía máy chủ cho mọi thao tác; không dựa vào việc ẩn nút trên giao diện. Ghi nhật ký mọi lần xem/thay đổi quyền.
- [x] Đặc tả giới hạn: mỗi Gmail mẹ tối đa 2 Gmail con; mỗi thiết bị tối đa 3 Gmail khác nhau. Xem `PARENT_CHILD_ACCOUNTS.md`.
- [ ] Triển khai kiểm tra giới hạn ở backend, quản lý thiết bị, luồng gỡ thiết bị và hỗ trợ khôi phục an toàn.

## Lộ trình thực hiện
1. **Nền tảng và trải nghiệm cốt lõi:** hoàn thiện bộ dựng, lưu/mở mẫu, quản lý lỗi, tải ảnh và xử lý hình học.
2. **AI và chất lượng mô hình:** tích hợp dịch vụ AI ở backend, đánh giá độ mịn, chi tiết, độ sâu và chất lượng lưới.
3. **Tệp CNC:** hoàn thiện pipeline STL; nghiên cứu JDP riêng; chỉ công bố hỗ trợ khi có bài kiểm tra mở lại thành công trong JDPaint 5.21.
4. **Backend và tài khoản:** cơ sở dữ liệu, đăng nhập, lưu trữ file, quyền truy cập, sao lưu và nhật ký.
5. **Cộng đồng và thương mại:** chợ mẫu, nhắn tin, thanh toán, điểm và quản trị.
6. **Kiểm thử và phát hành:** kiểm thử tự động, kiểm thử trình duyệt, thiết bị, bảo mật, tải file và nghiệm thu với JDPaint/CNC.

## Điều kiện còn thiếu để vận hành đầy đủ
- Máy chủ/backend và cơ sở dữ liệu được triển khai.
- Khóa API dịch vụ AI và giới hạn chi phí.
- Tài khoản nhà cung cấp lưu trữ file.
- Tài khoản cổng thanh toán và webhook.
- Tên miền/hosting và cấu hình HTTPS.
- Các mẫu JDP nhỏ, sạch, được tạo bằng JDPaint 5.21 và ảnh chụp thông số để nghiên cứu tương thích.

## Mốc
Mục tiêu thử nghiệm lần 2: **Noel 2026**. Mốc này là mục tiêu phát triển, không phải xác nhận đã hoàn thành.
