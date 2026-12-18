# NEXFORM AI — Chính sách hủy gói trong 5 ngày

## Quy tắc đã được chủ dự án chốt

- Mốc thời gian bắt đầu tại thời điểm cổng thanh toán xác nhận giao dịch **thành công** (không tính lúc người dùng bấm thanh toán).
- Cửa sổ thu hồi là **120 giờ liên tục (5 × 24 giờ)** kể từ thời điểm thanh toán thành công.
- Nếu người dùng hủy gói trước khi đủ 120 giờ, hệ thống phải:
  1. Chấm dứt quyền lợi của gói theo thời điểm hủy.
  2. Thu hồi các ưu đãi phát sinh từ chính giao dịch đó (ví dụ: miễn phí tạo mẫu, giảm điểm, quyền lợi dùng thử kèm gói).
  3. Thu hồi số điểm thưởng còn lại được cấp từ chính giao dịch đó.
  4. Ghi lại giao dịch cấp điểm, giao dịch thu hồi, thời điểm hủy, lý do và số điểm liên quan trong nhật ký không thể âm thầm sửa.
- Nếu đã đủ hoặc quá 120 giờ, không áp dụng cơ chế thu hồi theo quy tắc 5 ngày này. Việc hủy vẫn chấm dứt gia hạn theo điều khoản gói đã công bố.
- Chỉ thu hồi quyền lợi và điểm có nguồn gốc từ giao dịch bị hủy. Không được lấy nhầm điểm có trước giao dịch hoặc điểm người dùng nhận từ nguồn khác.
- Mọi thời điểm phải lưu dạng UTC ở máy chủ; giao diện hiển thị theo múi giờ người dùng.

## Xử lý điểm thưởng đã sử dụng

Mỗi lần cấp điểm từ giao dịch phải có mã nguồn (payment_id / grant_id). Khi hủy trong 120 giờ, hệ thống tính:
- Điểm thưởng còn lại từ grant đó: thu hồi bằng bút toán đảo.
- Điểm từ grant đó đã được tiêu: ghi nhận khoản điểm cần đối soát riêng trong sổ cái; không được âm thầm trừ điểm có nguồn khác. Cách xử lý số điểm đã tiêu (ví dụ số dư âm, giới hạn sử dụng tiếp, hoặc yêu cầu đối soát) phải được chốt trong điều khoản vận hành trước khi bật thanh toán thật.

## Yêu cầu kỹ thuật bắt buộc

- Kiểm tra điều kiện hủy ở backend, không tin thời gian hoặc số điểm do trình duyệt gửi lên.
- Webhook thanh toán phải được xác minh chữ ký và xử lý idempotent.
- Hủy/thu hồi phải idempotent: thao tác lặp không được thu hồi hai lần.
- Lưu ledger bất biến gồm payment_id, grant_id, user_id, số điểm, loại bút toán, timestamp và actor/source.
- Dùng transaction database để đồng bộ trạng thái gói, ưu đãi và sổ cái điểm.
- Hiển thị điều khoản 5 ngày trước khi người dùng xác nhận thanh toán và trước khi xác nhận hủy.
- Gửi thông báo kết quả và cung cấp lịch sử đối soát cho người dùng.

## Trạng thái triển khai

Đặc tả nghiệp vụ đã được ghi nhận trong repository. Backend tài khoản, thanh toán, sổ cái điểm và chức năng hủy gói hiện chưa tồn tại, nên quy tắc này **chưa tự động thực thi trong website**. Không được hiển thị trạng thái thu hồi thành công cho đến khi backend và kiểm thử tích hợp hoàn tất.
