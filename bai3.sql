CREATE DATABASE bai3;
USE bai3;

CREATE TABLE Departments (
    dept_id INT PRIMARY KEY AUTO_INCREMENT,
    dept_name VARCHAR(100) NOT NULL
);

CREATE TABLE Patients (
    patient_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES Departments(dept_id)
);

CREATE TABLE Invoices (
    invoice_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT,
    amount DECIMAL(15, 2) NOT NULL,
    invoice_date DATE,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id)
);

INSERT INTO Departments (dept_name) VALUES ('Khoa Nội'), ('Khoa Ngoại'), ('Khoa Nhi');

INSERT INTO Patients (full_name, dept_id) VALUES 
('Nguyễn Văn A', 1), ('Trần Thị B', 1), 
('Lê Văn C', 2), ('Phạm Thu D', 3);

INSERT INTO Invoices (patient_id, amount, invoice_date) VALUES 
(1, 500000, '2026-05-01'), (2, 750000, '2026-05-01'), 
(3, 1200000, '2026-05-02'), (4, 300000, '2026-05-02');

-- 3. Tạo View báo cáo tài chính khoa
CREATE VIEW Department_Revenue_View AS
SELECT 
    d.dept_name AS 'Tên khoa',
    COUNT(DISTINCT p.patient_id) AS 'Tổng số bệnh nhân',
    SUM(i.amount) AS 'Tổng doanh thu'
FROM Departments d
LEFT JOIN Patients p ON d.dept_id = p.dept_id
LEFT JOIN Invoices i ON p.patient_id = i.patient_id
GROUP BY d.dept_id, d.dept_name;

-- 4. Kiểm thử
-- Xem báo cáo tổng hợp
SELECT * FROM Department_Revenue_View;

-- Thử cập nhật doanh thu trực tiếp trên View (Sẽ bị hệ thống từ chối)
UPDATE Department_Revenue_View 
SET `Tổng doanh thu` = 10000000 
WHERE `Tên khoa` = 'Khoa Nội';