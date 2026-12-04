# Hệ Thống Đặt Lịch Khám Bệnh Trực Tuyến (`QuanLyPhongKham`)

Đồ án môn Lập trình Java Web xây dựng theo kiến trúc **MVC (Model - View - Controller)**, hỗ trợ bệnh nhân xem chuyên khoa, chọn bác sĩ, đặt lịch khám trực tuyến và tra cứu trạng thái lịch hẹn; đồng thời hỗ trợ bác sĩ/lễ tân đăng nhập để quản lý lịch khám và chuyên khoa.

## Công nghệ sử dụng

- **Ngôn ngữ & Nền tảng:** Java Web (Jakarta Servlet / JSP / JSTL 2.0 / EL)
- **Cơ sở dữ liệu:** MySQL 8 (kết nối qua JDBC)
- **Web Server:** Apache Tomcat 10.1
- **Giao diện:** HTML5, CSS3, Bootstrap 5, Bootstrap Icons

---

## 1. Các phần đã hoàn thành (Khung nền chung)

Dự án đã dựng sẵn toàn bộ phần Cơ sở dữ liệu, tầng Model, kết nối JDBC nền, thư viện và toàn bộ giao diện (View):

- **Cơ sở dữ liệu (`clinic_db.sql`):** Kịch bản tạo 4 bảng (`users`, `specialties`, `doctors`, `appointments`), khóa chính/khóa ngoại và dữ liệu kiểm thử mẫu.
- **Tầng Model (`src/main/java/model/`):**
  - `User.java` — Thực thể tài khoản quản trị/nhân viên.
  - `Specialty.java` — Thực thể chuyên khoa khám.
  - `Doctor.java` — Thực thể bác sĩ phụ trách.
  - `Appointment.java` — Thực thể phiếu đặt lịch khám bệnh.
- **Kết nối CSDL (`src/main/java/dal/DBContext.java`):** Lớp nền khởi tạo kết nối JDBC tới MySQL `clinic_db`.
- **Tầng Giao diện (`src/main/webapp/`):**
  - `index.jsp` — Trang chủ giới thiệu phòng khám, danh sách chuyên khoa, đội ngũ bác sĩ và modal phiếu đăng ký khám.
  - `booking-success.jsp` — Trang xác nhận thông tin sau khi bệnh nhân đặt lịch thành công.
  - `lookup.jsp` — Trang tra cứu trạng thái lịch hẹn và lời dặn bác sĩ qua số điện thoại.
  - `login.jsp` — Trang đăng nhập dành cho quản trị viên và lễ tân.
  - `admin-dashboard.jsp` — Bảng điều khiển thống kê, lọc và xử lý lịch hẹn.
  - `admin-specialties.jsp` — Trang quản lý danh mục chuyên khoa (thêm, sửa, xóa).
  - `includes/navbar.jsp` — Thanh điều hướng dùng chung.
  - `assets/css/style.css` & `assets/images/` — Bảng style giao diện và bộ 10 ảnh đại diện (5 chuyên khoa + 5 bác sĩ).
- **Cấu hình & Thư viện (`src/main/webapp/WEB-INF/`):**
  - `web.xml` — Khai báo trang khởi động (`home`).
  - `lib/` — Đã kèm đủ 3 file `.jar`: `mysql-connector-j-8.0.33.jar`, `jakarta.servlet.jsp.jstl-api-2.0.0.jar`, `jakarta.servlet.jsp.jstl-2.0.0.jar`.

---

## 2. Các phần thành viên cần làm tiếp

Các thành viên cần hoàn thiện tầng **DAL (DAO)** và tầng **Controller (Servlet)** theo danh sách các file và mục đích dưới đây:

### A. Tầng truy vấn dữ liệu (`src/main/java/dal/`)

| File cần tạo | Mục đích của file |
| :--- | :--- |
| `UserDAO.java` | Kế thừa `DBContext`; kiểm tra thông tin đăng nhập (tên đăng nhập, mật khẩu) từ bảng `users` và trả về đối tượng `User`. |
| `SpecialtyDAO.java` | Kế thừa `DBContext`; thực hiện các thao tác CRUD (lấy danh sách, lấy theo mã, thêm, sửa, xóa) trên bảng `specialties`. |
| `DoctorDAO.java` | Kế thừa `DBContext`; truy vấn danh sách bác sĩ, lấy bác sĩ theo chuyên khoa hoặc theo mã bác sĩ từ bảng `doctors`. |
| `AppointmentDAO.java` | Kế thừa `DBContext`; tạo lịch hẹn mới, lấy/lọc danh sách lịch hẹn theo nhiều tiêu chí, tra cứu lịch theo số điện thoại, thống kê số lượng theo trạng thái, cập nhật trạng thái/bác sĩ/ghi chú và xóa lịch hẹn. |

### B. Tầng điều khiển (`src/main/java/controller/`)

| File cần tạo | URL ánh xạ | Mục đích của file |
| :--- | :--- | :--- |
| `HomeServlet.java` | `/home` | Tải danh sách chuyên khoa và bác sĩ từ CSDL để hiển thị lên trang chủ `index.jsp`. |
| `BookServlet.java` | `/book` | Tiếp nhận dữ liệu từ phiếu đặt lịch khám của bệnh nhân, lưu xuống CSDL và chuyển sang trang `booking-success.jsp`. |
| `LookupServlet.java` | `/lookup` | Nhận số điện thoại bệnh nhân nhập vào, truy vấn các lịch hẹn tương ứng và hiển thị ra `lookup.jsp`. |
| `LoginServlet.java` | `/login` | Tiếp nhận tài khoản đăng nhập, xác thực với CSDL, lưu phiên làm việc vào `HttpSession` và điều hướng vào trang quản trị. |
| `LogoutServlet.java` | `/logout` | Hủy phiên đăng nhập (`HttpSession`) hiện tại và đưa người dùng về trang chủ. |
| `AdminAppointmentServlet.java` | `/admin-appointment` | Kiểm tra đăng nhập qua Session; hiển thị bảng thống kê, lọc lịch hẹn và xử lý duyệt/hoàn thành/hủy/xóa/cập nhật ghi chú bác sĩ trên `admin-dashboard.jsp`. |
| `AdminSpecialtyServlet.java` | `/admin-specialty` | Kiểm tra quyền Admin (`role = 1`); xử lý thêm, sửa, xóa các chuyên khoa trên `admin-specialties.jsp`. |

---

## 3. Hướng dẫn cài đặt nhanh cho thành viên mới

1. **Khởi tạo Cơ sở dữ liệu:** Mở MySQL Workbench (hoặc phpMyAdmin), chạy toàn bộ kịch bản trong file `clinic_db.sql` để tạo database `clinic_db`.
2. **Import vào Eclipse:** Tạo hoặc mở Dynamic Web Project chạy trên **Apache Tomcat 10.1** (bật Dynamic Web Module 5.0/6.0), đưa code từ repo này vào project.
3. **Cấu hình kết nối MySQL:** Mở `src/main/java/dal/DBContext.java` và thay `"YOUR_MYSQL_PASSWORD"` bằng mật khẩu tài khoản `root` MySQL trên máy của bạn.
4. **Hoàn thiện & Chạy thử:** Tạo các file DAO và Servlet theo bảng mục 2, sau đó chạy project trên Apache Tomcat 10.1.
