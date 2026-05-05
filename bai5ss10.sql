-- Tạo bảng chi nhánh miền Bắc
CREATE TABLE Records_North (
    Record_ID INT PRIMARY KEY,
    Patient_Name VARCHAR(100),
    Diagnosis TEXT,
    Record_Date DATE
);

-- Tạo bảng chi nhánh miền Nam
CREATE TABLE Records_South (
    Record_ID INT PRIMARY KEY,
    Patient_Name VARCHAR(100),
    Diagnosis TEXT,
    Record_Date DATE
);

-- Chèn dữ liệu mẫu (Cố tình để trùng Record_ID = 1 để kiểm tra xung đột)
INSERT INTO Records_North VALUES (1, 'Nguyen Van A', 'Flu', '2024-04-28');
INSERT INTO Records_North VALUES (1, 'Tran Thi B', 'Cold', '2024-04-29');

CREATE VIEW National_Record_View AS
SELECT Record_ID, Patient_Name, Diagnosis, Record_Date, 'North' AS Branch_Name -- Cột ảo định danh miền Bắc
FROM Records_North
UNION ALL
SELECT Record_ID, Patient_Name, Diagnosis, Record_Date, 'South' AS Branch_Name 
FROM Records_South;

SELECT * FROM National_Record_View;

-- Khi dùng UNION ALL: View sẽ hiển thị cả hai bản ghi 
-- Không có dữ liệu nào bị mất. Điều này phản ánh đúng thực tế vì đây là hai thực thể khác nhau ở hai hệ thống độc lập.