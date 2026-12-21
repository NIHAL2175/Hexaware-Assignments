USE HospitalRecordsDB;
GO

INSERT INTO Patient (PatientName, Address, Phone, insurance_id)
VALUES
('Arun Kumar', 'Anna Nagar, Chennai', '9876500001', 'INS1001'),
('Priya Sharma', 'T Nagar, Chennai', '9876500002', 'INS1002'),
('Rahul Das', 'Velachery, Chennai', '9876500003', NULL),
('Sneha Ravi', 'Adyar, Chennai', '9876500004', 'INS1004'),
('Karthik Raj', 'Porur, Chennai', '9876500005', NULL),
('Divya Mohan', 'Tambaram, Chennai', '9876500006', 'INS1006'),
('Vijay Kumar', 'Guindy, Chennai', '9876500007', NULL),
('Meena S', 'Mylapore, Chennai', '9876500008', 'INS1008'),
('Ajay Kumar', 'Perambur, Chennai', '9876500009', NULL),
('Nisha R', 'Ambattur, Chennai', '9876500010', 'INS1010');

INSERT INTO Department (DepartmentName)
VALUES ('Cardiology'), ('Neurology'), ('Orthopedics'),
       ('Dermatology'), ('Pediatrics');

INSERT INTO Doctor (DoctorName, DepartmentID)
VALUES
('Dr. Kumar', 1), ('Dr. Priya', 2), ('Dr. Raj', 3),
('Dr. Meena', 4), ('Dr. Anitha', 5), ('Dr. Ravi', 1),
('Dr. Suresh', 2), ('Dr. Divya', 3), ('Dr. Arun', 4),
('Dr. Nisha', 5);

INSERT INTO Visit (PatientID, DoctorID, VisitDate, Diagnosis, Prescription)
VALUES
(1, 1, '2026-12-01', 'High Blood Pressure', 'BP Medicine'),
(2, 2, '2026-12-02', 'Migraine', 'Pain Relief'),
(3, 3, '2026-12-03', 'Knee Pain', 'Physiotherapy'),
(4, 4, '2026-12-04', 'Skin Allergy', 'Skin Cream'),
(5, 5, '2026-12-05', 'Fever', 'Paracetamol'),
(6, 6, '2026-12-06', 'Chest Pain', 'ECG Test'),
(7, 7, '2026-12-07', 'Headache', 'Medicine'),
(8, 8, '2026-12-08', 'Back Pain', 'Pain Relief'),
(9, 9, '2026-12-09', 'Rash', 'Ointment'),
(10, 10, '2026-12-10', 'Cold', 'Cough Syrup');

INSERT INTO PatientBilling (VisitID, BillAmount)
VALUES
(1, 1500), (2, 800), (3, 1200), (4, 600), (5, 500),
(6, 2000), (7, 700), (8, 1000), (9, 650), (10, 450);
GO

UPDATE Patient
SET Address = 'Anna Nagar West, Chennai'
WHERE PatientID = 1;

DELETE FROM PatientBilling
WHERE BillID = -1;

SELECT P.PatientID, P.PatientName, V.VisitDate, V.Diagnosis
FROM Patient P
JOIN Visit V ON P.PatientID = V.PatientID
WHERE V.VisitDate >= '2026-12-01'
  AND V.VisitDate < '2027-01-01';

SELECT D.DoctorName, Dept.DepartmentName
FROM Doctor D
JOIN Department Dept ON D.DepartmentID = Dept.DepartmentID
WHERE Dept.DepartmentName LIKE '%Cardio%';
GO
