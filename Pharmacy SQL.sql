-- إنشاء قاعدة البيانات

CREATE DATABASE PharmacyDB;
USE PharmacyDB;


---

-- إنشاء الجداول

-- جدول الأدوية
CREATE TABLE Medicine (
MedicineID INT PRIMARY KEY,
MedicineName VARCHAR(50),
Category VARCHAR(30),
Price DECIMAL(10,2),
Quantity INT,
ExpiryDate DATE
);

-- جدول الزبائن
CREATE TABLE Customer (
CustomerID INT PRIMARY KEY,
CustomerName VARCHAR(50),
Phone VARCHAR(15)
);

-- جدول الأطباء
CREATE TABLE Doctor (
DoctorID INT PRIMARY KEY,
DoctorName VARCHAR(50),
Specialty VARCHAR(50)
);

-- جدول الوصفات الطبية
CREATE TABLE Prescription (
PrescriptionID INT PRIMARY KEY,
DoctorID INT,
CustomerID INT,
Date DATE,
FOREIGN KEY (DoctorID) REFERENCES Doctor(DoctorID),
FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
);

-- جدول الفواتير
CREATE TABLE Sales_Invoice (
InvoiceID INT PRIMARY KEY,
CustomerID INT,
Date DATE,
TotalAmount DECIMAL(10,2),
FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
);


---

-- إدخال بيانات (10 صفوف في كل جدول)

-- الأدوية
INSERT INTO Medicine VALUES
(1, 'Panadol', 'Painkiller', 2.50, 100, '2026-05-01'),
(2, 'Aspirin', 'Painkiller', 1.75, 80, '2026-07-15'),
(3, 'Amoxicillin', 'Antibiotic', 3.00, 50, '2027-01-01'),
(4, 'Cetirizine', 'Allergy', 2.00, 60, '2026-09-30'),
(5, 'Ibuprofen', 'Painkiller', 2.75, 70, '2026-08-10'),
(6, 'Paracetamol', 'Fever', 2.25, 120, '2026-10-20'),
(7, 'Vitamin C', 'Supplement', 1.50, 90, '2027-02-11'),
(8, 'Cough Syrup', 'Cold', 4.00, 40, '2026-06-05'),
(9, 'Insulin', 'Diabetes', 15.00, 30, '2026-12-01'),
(10, 'Antacid', 'Stomach', 3.25, 50, '2026-11-15');

-- الأطباء
INSERT INTO Doctor VALUES
(1, 'Dr. Hassan', 'Pediatrics'),
(2, 'Dr. Reem', 'Cardiology'),
(3, 'Dr. Sami', 'Dermatology'),
(4, 'Dr. Mona', 'General Medicine'),
(5, 'Dr. Khaled', 'ENT'),
(6, 'Dr. Lina', 'Dentist'),
(7, 'Dr. Fadi', 'Orthopedic'),
(8, 'Dr. Rasha', 'Neurology'),
(9, 'Dr. Tamer', 'Ophthalmology'),
(10, 'Dr. Amal', 'Gastroenterology');

-- الزبائن
INSERT INTO Customer VALUES
(1, 'Ali Ahmed', '777123456'),
(2, 'Sara Omar', '733987654'),
(3, 'Mohammed Saleh', '715555555'),
(4, 'Laila Nasser', '738112233'),
(5, 'Hassan Zaid', '716778899'),
(6, 'Noura Abdullah', '739112244'),
(7, 'Yousef Khaled', '737554433'),
(8, 'Amal Saeed', '731223344'),
(9, 'Rania Salem', '734889911'),
(10, 'Ibrahim Yaser', '735667788');

-- الوصفات الطبية
INSERT INTO Prescription VALUES
(1, 1, 1, '2025-10-15'),
(2, 2, 2, '2025-10-18'),
(3, 3, 3, '2025-10-20'),
(4, 4, 4, '2025-10-22'),
(5, 5, 5, '2025-10-25'),
(6, 6, 6, '2025-10-28'),
(7, 7, 7, '2025-11-01'),
(8, 8, 8, '2025-11-05'),
(9, 9, 9, '2025-11-08'),
(10, 10, 10, '2025-11-10');

-- الفواتير
INSERT INTO Sales_Invoice VALUES
(1, 1, '2025-10-15', 15.00),
(2, 2, '2025-10-18', 8.50),
(3, 3, '2025-10-20', 12.25),
(4, 4, '2025-10-22', 10.00),
(5, 5, '2025-10-25', 22.75),
(6, 6, '2025-10-28', 6.00),
(7, 7, '2025-11-01', 11.50),
(8, 8, '2025-11-05', 9.25),
(9, 9, '2025-11-08', 18.00),
(10, 10, '2025-11-10', 13.50);



-- 1. عرض كل الأدوية
SELECT * FROM Medicine;

-- 2. عرض الأدوية المنتهية الصلاحية
SELECT MedicineName, ExpiryDate
FROM Medicine
WHERE ExpiryDate < GETDATE();

-- 3. عرض كل الأطباء
SELECT * FROM Doctor;

-- 4. عرض كل الزبائن
SELECT * FROM Customer;

-- 5. عرض الفواتير مع اسم الزبون
SELECT s.InvoiceID, c.CustomerName, s.Date, s.TotalAmount
FROM Sales_Invoice s
JOIN Customer c ON s.CustomerID = c.CustomerID;

-- 6. عرض الوصفات الطبية مع الطبيب والزبون
SELECT p.PrescriptionID, d.DoctorName, c.CustomerName, p.Date
FROM Prescription p
JOIN Doctor d ON p.DoctorID = d.DoctorID
JOIN Customer c ON p.CustomerID = c.CustomerID;

-- 7. حساب عدد الأدوية المتوفرة حسب نوعها
SELECT Category, COUNT(*) AS NumberOfMedicines
FROM Medicine
GROUP BY Category;

-- 8. إجمالي المبيعات لكل زبون
SELECT c.CustomerName, SUM(s.TotalAmount) AS TotalSpent
FROM Customer c
JOIN Sales_Invoice s ON c.CustomerID = s.CustomerID
GROUP BY c.CustomerName
ORDER BY TotalSpent DESC;

-- 9. تحديث كمية دواء بعد البيع 
UPDATE Medicine
SET Quantity = Quantity - 10
WHERE MedicineID = 1;

-- 10. التحقق من الكمية بعد التحديث
SELECT MedicineName, Quantity FROM Medicine WHERE MedicineID = 1;



SELECT * FROM Medicine WHERE Price < 20;


SELECT * FROM Customer WHERE Phone LIKE '71%';


SELECT * FROM Doctor WHERE Specialty = 'Cardiology';

SELECT * FROM Prescription WHERE Date >= '2024-01-01';


SELECT AVG(Price) AS Average_Price FROM Medicine;

SELECT MIN(ExpiryDate) AS Nearest_Expiry FROM Medicine;

SELECT MAX(Price) AS Most_Expensive FROM Medicine;



UPDATE Medicine
SET Price = 25
WHERE MedicineID = 3;


SELECT Customer.CustomerName, Sales_Invoice.InvoiceID
FROM Sales_Invoice
RIGHT JOIN Customer ON Sales_Invoice.CustomerID = Customer.CustomerID;


SELECT Customer.CustomerName, Sales_Invoice.InvoiceID
FROM Customer
LEFT JOIN Sales_Invoice ON Sales_Invoice.CustomerID = Customer.CustomerID;



SELECT Customer.CustomerName, Sales_Invoice.InvoiceID
FROM Customer
FULL OUTER JOIN Sales_Invoice ON Sales_Invoice.CustomerID = Customer.CustomerID;


DELETE FROM Medicine WHERE MedicineID = 10;


CREATE VIEW Expensive_Medicines AS
SELECT MedicineName, Price FROM Medicine WHERE Price > 30;


CREATE VIEW Customer_Invoices AS
SELECT Customer.CustomerName, Sales_Invoice.InvoiceID
FROM Customer
INNER JOIN Sales_Invoice ON Sales_Invoice.CustomerID = Customer.CustomerID;


CREATE VIEW Doctor_Prescriptions AS
SELECT Doctor.DoctorName, Prescription.PrescriptionID
FROM Doctor
INNER JOIN Prescription ON Prescription.DoctorID = Doctor.DoctorID;

