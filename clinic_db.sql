-- Kịch bản tạo CSDL nâng cấp 4 bảng cho đồ án: Hệ thống Đặt lịch Khám bệnh Trực tuyến
DROP DATABASE IF EXISTS clinic_db;
CREATE DATABASE clinic_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE clinic_db;

-- 1. Bảng tài khoản quản trị & nhân sự
CREATE TABLE users (
    username VARCHAR(50) PRIMARY KEY,
    password VARCHAR(50) NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    role INT NOT NULL -- 1: Quản trị viên / Bác sĩ trưởng, 2: Nhân viên lễ tân
);

-- 2. Bảng chuyên khoa khám
CREATE TABLE specialties (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    fee DOUBLE NOT NULL,
    room_number VARCHAR(20) NOT NULL,
    description TEXT
);

-- 3. Bảng bác sĩ phụ trách theo chuyên khoa
CREATE TABLE doctors (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    degree VARCHAR(50) NOT NULL,
    specialty_id INT NOT NULL,
    phone VARCHAR(20),
    FOREIGN KEY (specialty_id) REFERENCES specialties(id) ON DELETE CASCADE
);

-- 4. Bảng lịch hẹn bệnh nhân
CREATE TABLE appointments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    patient_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    gender VARCHAR(10) DEFAULT 'Nam',
    birth_year INT,
    specialty_id INT NOT NULL,
    doctor_id INT,
    appointment_date DATE NOT NULL,
    appointment_time VARCHAR(20) NOT NULL,
    status VARCHAR(30) DEFAULT 'Pending',
    symptoms TEXT,
    doctor_notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (specialty_id) REFERENCES specialties(id) ON DELETE CASCADE,
    FOREIGN KEY (doctor_id) REFERENCES doctors(id) ON DELETE SET NULL
);

INSERT INTO users (username, password, full_name, role) VALUES
('admin', '123', 'BS.CKII Nguyễn Minh Hoàng (Quản trị)', 1),
('staff', '123', 'Lễ tân Trần Thu Hà', 2);

INSERT INTO specialties (name, fee, room_number, description) VALUES
('Khám Nội Tổng Quát', 150000, 'Phòng 101 - Tầng 1', 'Khám sức khỏe tổng quát, đo huyết áp, tim mạch, hô hấp và tư vấn định kỳ'),
('Chuyên Khoa Răng Hàm Mặt', 200000, 'Phòng 102 - Tầng 1', 'Khám răng, lấy cao răng siêu âm, hàn trám thẩm mỹ, nhổ răng khôn'),
('Chuyên Khoa Tai Mũi Họng', 180000, 'Phòng 201 - Tầng 2', 'Nội soi tai mũi họng ống mềm, điều trị viêm xoang, viêm họng, viêm tai giữa'),
('Chuyên Khoa Da Liễu', 250000, 'Phòng 202 - Tầng 2', 'Khám và điều trị dị ứng da, mụn trứng cá, viêm da cơ địa, soi da chuyên sâu'),
('Chuyên Khoa Nhi', 180000, 'Phòng 103 - Tầng 1', 'Khám bệnh lý trẻ em, tư vấn dinh dưỡng và theo dõi phát triển thể chất');

INSERT INTO doctors (full_name, degree, specialty_id, phone) VALUES
('Nguyễn Minh Hoàng', 'BS.CKII', 1, '0901112233'),
('Lê Thanh Tùng', 'ThS.BS', 2, '0902223344'),
('Phạm Thu Hương', 'BS.CKI', 3, '0903334455'),
('Trần Quốc Bảo', 'ThS.BS', 4, '0904445566'),
('Đỗ Ngọc Mai', 'BS.CKI', 5, '0905556677');

INSERT INTO appointments (patient_name, phone, gender, birth_year, specialty_id, doctor_id, appointment_date, appointment_time, status, symptoms, doctor_notes) VALUES
('Trần Văn Nam', '0912345678', 'Nam', 1995, 1, 1, CURDATE(), '08:00 - 09:00', 'Confirmed', 'Đau đầu nhẹ, mệt mỏi kéo dài 3 ngày, cần kiểm tra huyết áp', 'Đã xác nhận lịch qua SĐT, nhắc bệnh nhân nhịn ăn sáng để xét nghiệm máu.'),
('Lê Thị Bích Ngọc', '0987654321', 'Nữ', 2001, 2, 2, CURDATE(), '09:00 - 10:00', 'Pending', 'Đau răng hàm dưới bên phải khi nhai đồ cứng', NULL),
('Phạm Hoàng Quân', '0933445566', 'Nam', 1988, 3, 3, CURDATE(), '14:00 - 15:00', 'Completed', 'Đau rát cổ họng, nghẹt mũi và ho khan về đêm', 'Viêm họng cấp nhẹ. Đã kê đơn 5 ngày thuốc và hẹn tái khám nếu còn sốt.');
