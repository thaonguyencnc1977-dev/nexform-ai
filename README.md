# NEXFORM AI

Nền tảng thiết kế 2D/3D và chuẩn bị mô hình cho quy trình CNC.

## Trạng thái hiện tại
Đây là nguyên mẫu đang phát triển, chưa phải sản phẩm hoàn chỉnh. Trang chủ và bộ dựng relief 3D chạy phía trình duyệt; bộ dựng có thể lưu cấu hình cục bộ và tải STL trung gian để nhập vào JDPaint 5.21.

**Chưa có:** AI tạo phù điêu thực sự, backend, tài khoản, đồng bộ cloud, chợ thiết kế, nhắn tin, thanh toán, hệ thống điểm/đăng ký, và bộ ghi JDP trực tiếp đã được kiểm chứng.

## Chính sách gói thành viên
Đã ghi nhận đặc tả hủy gói trong 120 giờ (5 ngày) kể từ lúc thanh toán thành công: thu hồi ưu đãi và điểm còn lại có nguồn từ giao dịch đó; điểm đã tiêu phải được đối soát riêng. Chi tiết tại [SUBSCRIPTION_POLICY.md](SUBSCRIPTION_POLICY.md). Quy tắc hiện mới ở mức đặc tả, chưa tự động chạy vì repository chưa có backend, thanh toán và sổ cái điểm.

## Tài khoản phụ huynh và tài khoản con
Đã ghi nhận đặc tả liên kết Gmail phụ huynh–con, quyền quản lý thời gian và thanh toán, giới hạn dữ liệu riêng tư và xác nhận liên kết. Mỗi Gmail mẹ tối đa 2 Gmail con; mỗi thiết bị tối đa 3 Gmail khác nhau. Đây mới là tài liệu thiết kế; chức năng chưa hoạt động vì hệ thống chưa có backend/tài khoản. Xem [PARENT_CHILD_ACCOUNTS.md](PARENT_CHILD_ACCOUNTS.md).

## Chạy thử
Mở `index.html` trong trình duyệt. Vào khu vực tạo mẫu để mở `workspace.html`. Cần Internet để tải Three.js từ CDN. Tài sản được lưu trong localStorage của trình duyệt hiện tại; xóa dữ liệu trang web có thể làm mất tài sản này.

## JDPaint 5.21
NEXFORM AI hiện tải STL trung gian. Nhập STL trong JDPaint qua **File → Import → 3D Model… → STL File**, kiểm tra lưới/kích thước rồi lưu bằng JDPaint. Đây không phải xuất JDP trực tiếp.

## Tài liệu
- [Kế hoạch toàn dự án](PROJECT_PLAN.md)
- [Hướng dẫn kiểm thử](TESTING_GUIDE.md)
- [Ghi chú nghiên cứu JDP](JDP_FORMAT_NOTES.md)

Mục tiêu thử nghiệm lần 2: Noel 2026.
