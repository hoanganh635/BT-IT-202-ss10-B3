-- [Bài 3] BÁO CÁO TÀI CHÍNH KHOA

-- 1. Khởi tạo cấu trúc bảng
CREATE TABLE Departments (
    Department_ID INT PRIMARY KEY AUTO_INCREMENT,
    Department_Name VARCHAR(100)
);

CREATE TABLE Patients (
    Patient_ID INT PRIMARY KEY AUTO_INCREMENT,
    Full_Name VARCHAR(100),
    Department_ID INT,
    FOREIGN KEY (Department_ID) REFERENCES Departments(Department_ID)
);

CREATE TABLE Invoices (
    Invoice_ID INT PRIMARY KEY AUTO_INCREMENT,
    Patient_ID INT,
    Amount DECIMAL(10,2),
    FOREIGN KEY (Patient_ID) REFERENCES Patients(Patient_ID)
);

-- 2. Thêm dữ liệu mẫu
INSERT INTO Departments (Department_Name)
VALUES ('Khoa Nội'), ('Khoa Ngoại'), ('Khoa Nhi'), ('Khoa Sản');

INSERT INTO Patients (Full_Name, Department_ID)
VALUES 
('Nguyen Van A', 1),
('Tran Thi B', 2),
('Le Van C', 3),
('Pham Thi D', 1),
('Do Thi E', 4),
('Hoang Van F', 2);

INSERT INTO Invoices (Patient_ID, Amount)
VALUES 
(1, 500000),
(2, 700000),
(3, 300000),
(4, 450000),
(5, 800000),
(6, 600000);

-- 3. Tạo View báo cáo tài chính khoa
CREATE VIEW Department_Revenue_View AS
SELECT 
    d.Department_Name AS Ten_Khoa,
    COUNT(p.Patient_ID) AS Tong_So_Benh_Nhan,
    SUM(i.Amount) AS Tong_Doanh_Thu
FROM Departments d
LEFT JOIN Patients p ON d.Department_ID = p.Department_ID
LEFT JOIN Invoices i ON p.Patient_ID = i.Patient_ID
GROUP BY d.Department_Name;

-- 4. Kiểm thử truy vấn báo cáo
SELECT * FROM Department_Revenue_View;

-- 5. Kiểm thử hành vi cập nhật (View không cho phép UPDATE)
-- Thử thay đổi doanh thu trực tiếp trên View (sẽ bị từ chối)
UPDATE Department_Revenue_View
SET Tong_Doanh_Thu = 9999999
WHERE Ten_Khoa = 'Khoa Nội';

-- 6. Giải thích
-- View Department_Revenue_View sử dụng các hàm tổng hợp (COUNT, SUM)
-- nên là View chỉ đọc (Read-only), không thể cập nhật dữ liệu trực tiếp.
-- View này giúp kế toán xem tổng số bệnh nhân và tổng doanh thu từng khoa
-- mà không truy cập vào thông tin chi tiết của từng bệnh nhân, đảm bảo tính bảo mật.

-- => Kết luận:
-- View tổng hợp dữ liệu từ 3 bảng Departments, Patients, Invoices.
-- Cho phép xem báo cáo tài chính tổng hợp theo khoa.
-- Không cho phép chỉnh sửa dữ liệu trực tiếp trên View để đảm bảo tính minh bạch.
