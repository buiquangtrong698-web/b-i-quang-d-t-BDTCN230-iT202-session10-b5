CREATE DATABASE b5_ss10;
USE b5_ss10;

-- 1. TẠO 2 BẢNG

CREATE TABLE Records_North (
    Record_ID INT,
    Patient_Name VARCHAR(100),
    Diagnosis TEXT,
    Record_Date DATE
);

CREATE TABLE Records_South (
    Record_ID INT,
    Patient_Name VARCHAR(100),
    Diagnosis TEXT,
    Record_Date DATE
);

-- 2. DỮ LIỆU MẪU (có trùng ID)

INSERT INTO Records_North VALUES
(1, 'Nguyen Van A', 'Flu', '2026-04-28'),
(2, 'Tran Van C', 'Fever', '2026-04-29');

INSERT INTO Records_South VALUES
(1, 'Le Thi B', 'Cold', '2026-04-28'),
(3, 'Pham Van D', 'Covid', '2026-04-30');

-- 3. TẠO VIEW GỘP (UNION ALL)
CREATE OR REPLACE VIEW National_Record_View AS
SELECT Record_ID, Patient_Name, Diagnosis, Record_Date, 'North' AS Branch_Name   
FROM Records_North;

SELECT Record_ID, Patient_Name, Diagnosis, Record_Date, 'South' AS Branch_Name   -- cột ảo
FROM Records_South;

-- 4. TRUY VẤN VIEW
SELECT * FROM National_Record_View;