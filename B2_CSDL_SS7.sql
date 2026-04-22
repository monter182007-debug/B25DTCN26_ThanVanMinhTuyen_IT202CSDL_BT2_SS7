-- Tao database 
create database university_finace;
use university_finace;

-- Tao bang
create table Payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    amount DECIMAL(15, 2), -- Dùng DECIMAL để tính toán tiền tệ chính xác
    payment_date DATE
);

-- Them du lieu mau
INSERT INTO Payments (student_id, amount, payment_date) VALUES
(1, 5000000, '2026-01-10'), (1, 6000000, '2026-02-15'), 
(2, 8000000, '2026-01-20'),                            
(3, 12000000, '2026-03-01'),                           
(4, 3000000, '2026-03-05'), (4, 2000000, '2026-04-10'); 

-- 1 Kien thuc du lieu
-- Derived Table" (Bảng dẫn xuất) là : một bảng tạm thời được sinh ra từ kết quả của một câu lệnh SELECT.
-- Nó chỉ tồn tại trong bộ nhớ RAM lúc câu lệnh đang chạy.
-- SQL bat buoc gat gao o from . Vi neu ko dat ten bi danh thi cau lenh select ben ngoai se ko biet 
-- goi ten no la gi de lay du lieu ra

-- Sua code 
SELECT SUM(vip_list.total_spent) AS 'Tong_Thu_Tu_VIP'
FROM (
    SELECT student_id, SUM(amount) AS total_spent
    FROM Payments
    GROUP BY student_id
    HAVING SUM(amount) > 10000000
) AS vip_list;
