CREATE DATABASE HospitalRecordsDB;
GO

USE HospitalRecordsDB;
GO

CREATE TABLE Patient (
    PatientID INT IDENTITY(1,1) PRIMARY KEY,
    PatientName VARCHAR(100) NOT NULL,
    Address VARCHAR(200),
    Phone VARCHAR(15) UNIQUE
);

CREATE TABLE Department (
    DepartmentID INT IDENTITY(1,1) PRIMARY KEY,
    DepartmentName VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Doctor (
    DoctorID INT IDENTITY(1,1) PRIMARY KEY,
    DoctorName VARCHAR(100) NOT NULL,
    DepartmentID INT NOT NULL,
    CONSTRAINT FK_Doctor_Department
        FOREIGN KEY (DepartmentID) REFERENCES Department(DepartmentID)
);

CREATE TABLE Visit (
    VisitID INT IDENTITY(1,1) PRIMARY KEY,
    PatientID INT NOT NULL,
    DoctorID INT NOT NULL,
    VisitDate DATE NOT NULL,
    Diagnosis VARCHAR(200),
    Prescription VARCHAR(200),
    CONSTRAINT CK_VisitDate
        CHECK (VisitDate >= '2000-01-01' AND VisitDate <= '2099-12-31'),
    CONSTRAINT FK_Visit_Patient
        FOREIGN KEY (PatientID) REFERENCES Patient(PatientID),
    CONSTRAINT FK_Visit_Doctor
        FOREIGN KEY (DoctorID) REFERENCES Doctor(DoctorID)
);

CREATE TABLE Billing (
    BillID INT IDENTITY(1,1) PRIMARY KEY,
    VisitID INT NOT NULL UNIQUE,
    BillAmount DECIMAL(10,2) NOT NULL CHECK (BillAmount >= 0),
    Status VARCHAR(20) NOT NULL CONSTRAINT DF_Billing_Status DEFAULT 'Open',
    CONSTRAINT FK_Billing_Visit
        FOREIGN KEY (VisitID) REFERENCES Visit(VisitID)
);
GO

ALTER TABLE Patient
ADD insurance_id VARCHAR(30) NULL;
GO

EXEC sp_rename 'dbo.Billing', 'PatientBilling';
GO

ALTER TABLE Visit
DROP CONSTRAINT CK_VisitDate;
GO

ALTER TABLE Visit
ADD CONSTRAINT CK_VisitDate_Valid
CHECK (VisitDate >= '2000-01-01' AND VisitDate <= '2099-12-31');
GO

SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE';
GO
