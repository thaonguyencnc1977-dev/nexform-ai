# Tài khoản phụ huynh và tài khoản con — NEXFORM AI

## Mục tiêu
Cho phép người dùng liên kết một tài khoản phụ huynh (Gmail mẹ) với một hoặc nhiều tài khoản con. Mỗi người vẫn có tài khoản, tài sản và lịch sử riêng.

## Thuật ngữ
- **Gmail mẹ / tài khoản phụ huynh:** email đăng nhập đã xác minh của người quản lý.
- **Gmail con / tài khoản con:** email đăng nhập đã xác minh của người dùng được quản lý.
- Email/Gmail chỉ là định danh đăng nhập hoặc liên hệ. Không được tự suy luận quan hệ phụ huynh–con chỉ từ tên, họ hoặc địa chỉ email.

## Liên kết tài khoản
1. Phụ huynh đăng nhập, nhập email tài khoản con hoặc tạo mã mời dùng một lần.
2. Hệ thống gửi lời mời có thời hạn; không tiết lộ liệu một email bất kỳ đã có tài khoản hay chưa.
3. Tài khoản con đăng nhập và xác nhận liên kết. Với tài khoản chưa đủ tuổi theo quy định áp dụng, cần quy trình xác nhận phụ huynh phù hợp.
4. Ghi nhận thời điểm, hai account ID, trạng thái, phương thức xác nhận và nhật ký kiểm toán.
5. Không cho phép một tài khoản con bị gắn với nhiều phụ huynh nếu chưa có quy tắc chia sẻ/ủy quyền rõ ràng.

## Giới hạn số lượng tài khoản (quy định bắt buộc)
- **Mỗi Gmail mẹ được liên kết tối đa 2 Gmail con.** Khi đã đủ 2 tài khoản con đang liên kết, hệ thống không cho gửi hoặc chấp nhận lời mời liên kết con thứ ba.
- **Mỗi thiết bị được sử dụng tối đa 3 tài khoản Gmail khác nhau trên NEXFORM AI.** Tính theo các tài khoản Gmail đã xác minh và đăng nhập trên thiết bị đó, không chỉ số tài khoản đang đăng nhập cùng lúc.
- Khi thiết bị đạt giới hạn, không cho thêm Gmail thứ tư trên thiết bị đó. Có quy trình hỗ trợ khi người dùng đổi/mất thiết bị hoặc cần gỡ một tài khoản cũ; yêu cầu xác minh chủ tài khoản và ghi nhật ký.
- Việc nhận diện thiết bị phải dùng cơ chế quản lý thiết bị phía máy chủ và biện pháp chống lạm dụng phù hợp; không tuyên bố nhận diện tuyệt đối vì định danh thiết bị có thể bị thay đổi hoặc giả mạo.
- Không tự động khóa tài khoản chỉ vì nhiều người trong gia đình dùng chung thiết bị; hiển thị cảnh báo và hướng dẫn xử lý trước khi từ chối thêm tài khoản.
- Các giới hạn được kiểm tra ở backend trong lúc liên kết và đăng nhập, không chỉ giới hạn trên giao diện.
 
## Quyền của phụ huynh
- Xem danh sách tài khoản con đã liên kết và trạng thái tài khoản.
- Xem thời gian sử dụng tổng hợp, trạng thái gói, số dư điểm tổng quát và lịch sử giao dịch có liên quan đến thanh toán.
- Thiết lập giới hạn thời gian sử dụng.
- Phê duyệt hoặc từ chối các giao dịch trả phí mà hệ thống đánh dấu cần phê duyệt.
- Nhận thông báo bảo mật và thông báo về thay đổi gói/giao dịch.

## Quyền riêng tư của tài khoản con
- Tài sản, bản vẽ và dữ liệu cá nhân vẫn thuộc phạm vi tài khoản con.
- Mặc định không cho phụ huynh xem mật khẩu, nội dung hộp thư, nội dung tin nhắn riêng, tệp riêng hoặc nội dung trao đổi riêng tư.
- Tài khoản con được thông báo rõ dữ liệu tổng hợp nào phụ huynh có thể xem.
- Chỉ chia sẻ dữ liệu chi tiết hơn khi có cơ sở hợp lệ, thông báo minh bạch và thiết lập quyền riêng phù hợp.

## Hủy liên kết và bảo mật
- Hủy liên kết cần xác thực lại; thông báo cho cả hai tài khoản và ghi nhật ký.
- Có cơ chế xử lý tranh chấp, mất quyền truy cập, tài khoản bị xâm nhập và yêu cầu hỗ trợ.
- Mã mời phải ngẫu nhiên, dùng một lần, hết hạn và lưu dạng băm.
- Kiểm tra quyền ở backend trên từng API; không chỉ ẩn nút ở frontend.
- Chống dò email, CSRF, chiếm phiên, liên kết nhầm tài khoản và lạm dụng yêu cầu mời.
- Mọi hành động xem dữ liệu quản lý, phê duyệt giao dịch, đổi giới hạn và hủy liên kết đều có audit log.

## Trạng thái triển khai
Đây là đặc tả sản phẩm. Hiện NEXFORM AI chưa có backend, hệ thống tài khoản, xác minh email hay cơ sở dữ liệu để thực thi chức năng. Không được hiển thị tính năng như đã hoạt động cho đến khi triển khai và kiểm thử đầy đủ.
