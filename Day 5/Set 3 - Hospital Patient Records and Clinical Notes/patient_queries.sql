USE HospitalRecordsDB;
GO

SELECT * FROM Visits;

INSERT INTO Patients
(PatientName, DateOfBirth, Gender, Phone, Address, InsuranceID)
VALUES
('Sanjay R', '1996-05-14', 'Male', '9876500199', 'Erode', 'INS1003');

SELECT * FROM Patients
WHERE PatientName = 'Sanjay R';

UPDATE Patients
SET Phone = '9876500200'
WHERE PatientID = 3;

SELECT * FROM Patients
WHERE PatientID = 3;

INSERT INTO Visits
(PatientID, DoctorID, VisitDate, Diagnosis, Prescription)
VALUES
(7, 1, '2026-12-15', 'Chest discomfort', 'ECG test');

DELETE FROM PatientBilling
WHERE BillID = 8;

SELECT * FROM PatientBilling;

SELECT P.PatientID, P.PatientName, V.VisitDate, V.Diagnosis
FROM Patients P
JOIN Visits V ON P.PatientID = V.PatientID
WHERE V.VisitDate >= '2026-12-01'
  AND V.VisitDate < '2027-01-01';

SELECT D.DoctorID, D.DoctorName, DP.DepartmentName
FROM Doctors D
JOIN Departments DP ON D.DepartmentID = DP.DepartmentID
WHERE DP.DepartmentName LIKE '%Cardio%';