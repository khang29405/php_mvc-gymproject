# Website quản lý phòng tập Gym

Tài liệu phối hợp của nhóm (Khang, Thông). Trạng thái công việc được cập nhật tại đây.

## Thông tin chung

Website quản lý hội viên, gói tập, thanh toán, check-in, huấn luyện viên (PT) và thiết bị của phòng tập.

- **Người dùng:** Admin, Lễ tân, Hội viên.
- **Công nghệ:** PHP 8 thuần theo mô hình MVC, MySQL (PDO), Bootstrap 5, XAMPP, Git và GitHub.
- **Chạy thử:** import `database.sql`, chạy `php -S localhost:8000 -t public`, đăng nhập `admin` / `123456`.

## Phân công và tiến độ

Ký hiệu: `[ ]` chưa thực hiện, `[~]` đang thực hiện, `[x]` đã merge vào `main`.

**Đã hoàn thành:** database.

### Khang

| Mã | Chức năng | Công việc | Trạng thái |
|---|---|---|---|
| A0 | Khung dự án | Dựng khung MVC, đăng nhập, phân quyền | [~] |
| A1 | Hội viên | Danh sách, tìm kiếm, thêm, sửa, xem chi tiết | [ ] |
| A2 | Nhân viên và tài khoản | Thêm, sửa nhân viên; cấp, khóa, đặt lại mật khẩu tài khoản | [ ] |
| A3 | Check-in | Ghi nhận vào tập khi gói còn hạn; xem lịch sử | [ ] |
| A4 | Trang của hội viên | Xem thông tin, gói tập, lịch sử check-in, lịch PT | [ ] |
| A5 | Thiết bị | Quản lý loại thiết bị, thiết bị, tình trạng | [ ] |
| A6 | Lịch tập với PT | Xếp, hủy, hoàn thành buổi tập; không trùng giờ PT | [ ] |

### Thông

| Mã | Chức năng | Công việc | Trạng thái |
|---|---|---|---|
| B1 | Gói tập | Danh sách, thêm, sửa, ngừng bán | [ ] |
| B2 | Đăng ký và gia hạn | Chọn hội viên, gói, PT; tính thời hạn và số tiền | [ ] |
| B3 | Thanh toán | Ghi nhận thu tiền, danh sách, phiếu thu | [ ] |
| B4 | Huấn luyện viên | Thêm, sửa, cho nghỉ | [ ] |
| B5 | Thống kê | Doanh thu theo tháng, hội viên sắp hết hạn | [ ] |
| B6 | Trang giới thiệu và tư vấn | Trang chủ, form yêu cầu tư vấn, xử lý yêu cầu | [ ] |

### Hoàn thiện

| Công việc | Người làm | Trạng thái |
|---|---|---|
| Kiểm thử chức năng B1–B6 | Khang | [ ] |
| Kiểm thử chức năng A1–A6 | Thông | [ ] |
| Báo cáo: phần chức năng | Mỗi người phần của mình | [ ] |
| Báo cáo: phần chung (giới thiệu, phân tích) | Thông | [ ] |
| Slide | Khang | [ ] |
| Demo | Khang, Thông | [ ] |

## Quy tắc code

### Đặt tên

Mã nguồn được đặt tên bằng tiếng Anh.

| Thành phần | Kiểu | Ví dụ |
|---|---|---|
| Class, file class | PascalCase | `MemberController.php` |
| Hàm, biến | camelCase | `getMembers()`, `$memberId` |
| Thư mục view, URL, file CSS/JS | kebab-case | `check-in` |
| Hằng số | UPPER_CASE | `ROLE_ADMIN` |

Ngoại lệ: bảng và cột trong database dùng tiếng Việt không dấu theo ERD. Khung MVC hiện có giữ nguyên tên.

### Nguyên tắc

- SQL chỉ viết trong Model. View không truy vấn database.
- Sử dụng prepared statement, escape dữ liệu khi hiển thị, form POST có CSRF token.
- Khóa chính là mã do PHP sinh, không dùng `AUTO_INCREMENT`.
- Mỗi thành viên chỉ sửa phần được phân công. Thay đổi file chung (khung MVC, layout, database) phải thông báo trước.

## Quy trình Git

Mỗi chức năng được phát triển trên một nhánh riêng. Không commit trực tiếp vào `main`.

1. `git checkout main`, sau đó `git pull`.
2. Tạo nhánh: `git checkout -b feature/members`.
3. Lập trình, kiểm thử và commit. Ví dụ: `Them danh sach hoi vien`.
4. Merge `main` mới nhất vào nhánh và xử lý xung đột.
5. `git push`, tạo **Pull Request**. Thành viên còn lại review trước khi merge.
6. Cập nhật trạng thái chức năng trong tài liệu này.
