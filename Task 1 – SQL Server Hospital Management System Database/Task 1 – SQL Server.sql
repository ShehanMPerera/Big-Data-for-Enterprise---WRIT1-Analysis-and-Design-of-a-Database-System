/* =====================================================
   Task 1 – SQL Server: Hospital Management System Database

   Name - W P S Shehan Miraj Perera 
   Sudent ID :st20357386
   
   ===================================================== */

/* =====================================================
   HOSPITAL MANAGEMENT SYSTEM DATABASE
   Based on Task 1 – SQL Server - Sample_Dataset.xlsx
   ===================================================== */

IF DB_ID('HospitalManagementDB') IS NULL
BEGIN
    CREATE DATABASE HospitalManagementDB;
END;
GO

USE HospitalManagementDB;
GO

/* Drop child tables first because of foreign keys */
DROP TABLE IF EXISTS Billing;
DROP TABLE IF EXISTS Prescription;
DROP TABLE IF EXISTS Admission;
DROP TABLE IF EXISTS Appointment;
DROP TABLE IF EXISTS Doctor;
DROP TABLE IF EXISTS Patient;
DROP TABLE IF EXISTS Department;
GO

/* =====================================================
   1. Department Table
   ===================================================== */

CREATE TABLE Department (
    DepartmentID VARCHAR(3) PRIMARY KEY,
    DepartmentName NVARCHAR(80) NOT NULL UNIQUE,
    Location NVARCHAR(100) NOT NULL
);
GO

/* =====================================================
   2. Patient Table
   ===================================================== */

CREATE TABLE Patient (
    PatientID VARCHAR(4) PRIMARY KEY,
    FirstName NVARCHAR(50) NOT NULL,
    LastName NVARCHAR(50) NOT NULL,
    DOB DATE NOT NULL,
    Gender CHAR(1) NOT NULL,
    Phone NVARCHAR(20) NOT NULL UNIQUE,
    Address NVARCHAR(150) NULL,
    CONSTRAINT CK_Patient_Gender
        CHECK (Gender IN ('M', 'F', 'O'))
);
GO

/* =====================================================
   3. Doctor Table
   ===================================================== */

CREATE TABLE Doctor (
    DoctorID VARCHAR(4) PRIMARY KEY,
    FirstName NVARCHAR(50) NOT NULL,
    LastName NVARCHAR(50) NOT NULL,
    Specialization NVARCHAR(80) NOT NULL,
    DepartmentID VARCHAR(3) NOT NULL,
    Phone NVARCHAR(20) NOT NULL UNIQUE,
    CONSTRAINT FK_Doctor_Department
        FOREIGN KEY (DepartmentID) REFERENCES Department(DepartmentID)
);
GO

/* =====================================================
   4. Appointment Table
   ===================================================== */

CREATE TABLE Appointment (
    AppointmentID VARCHAR(4) PRIMARY KEY,
    PatientID VARCHAR(4) NOT NULL,
    DoctorID VARCHAR(4) NOT NULL,
    AppointmentDate DATE NOT NULL,
    AppointmentTime TIME(0) NOT NULL,
    Status NVARCHAR(20) NOT NULL,
    CONSTRAINT FK_Appointment_Patient
        FOREIGN KEY (PatientID) REFERENCES Patient(PatientID),
    CONSTRAINT FK_Appointment_Doctor
        FOREIGN KEY (DoctorID) REFERENCES Doctor(DoctorID),
    CONSTRAINT CK_Appointment_Status
        CHECK (Status IN ('Scheduled', 'Completed', 'Cancelled'))
);
GO

/* =====================================================
   5. Admission Table
   ===================================================== */

CREATE TABLE Admission (
    AdmissionID VARCHAR(4) PRIMARY KEY,
    PatientID VARCHAR(4) NOT NULL,
    DoctorID VARCHAR(4) NOT NULL,
    AdmissionDate DATE NOT NULL,
    DischargeDate DATE NULL,
    WardNo NVARCHAR(20) NOT NULL,
    CONSTRAINT FK_Admission_Patient
        FOREIGN KEY (PatientID) REFERENCES Patient(PatientID),
    CONSTRAINT FK_Admission_Doctor
        FOREIGN KEY (DoctorID) REFERENCES Doctor(DoctorID),
    CONSTRAINT CK_Admission_DischargeDate
        CHECK (DischargeDate IS NULL OR DischargeDate >= AdmissionDate)
);
GO

/* =====================================================
   6. Prescription Table
   ===================================================== */

CREATE TABLE Prescription (
    PrescriptionID VARCHAR(4) PRIMARY KEY,
    AppointmentID VARCHAR(4) NOT NULL,
    MedicineName NVARCHAR(100) NOT NULL,
    Dosage NVARCHAR(50) NOT NULL,
    Duration NVARCHAR(50) NOT NULL,
    CONSTRAINT FK_Prescription_Appointment
        FOREIGN KEY (AppointmentID) REFERENCES Appointment(AppointmentID)
);
GO

/* =====================================================
   7. Billing Table
   ===================================================== */

CREATE TABLE Billing (
    BillID VARCHAR(4) PRIMARY KEY,
    PatientID VARCHAR(4) NOT NULL,
    AppointmentID VARCHAR(4) NULL,
    AdmissionID VARCHAR(4) NULL,
    Amount DECIMAL(10,2) NOT NULL,
    PaymentStatus NVARCHAR(20) NOT NULL,
    BillDate DATE NOT NULL,
    CONSTRAINT FK_Billing_Patient
        FOREIGN KEY (PatientID) REFERENCES Patient(PatientID),
    CONSTRAINT FK_Billing_Appointment
        FOREIGN KEY (AppointmentID) REFERENCES Appointment(AppointmentID),
    CONSTRAINT FK_Billing_Admission
        FOREIGN KEY (AdmissionID) REFERENCES Admission(AdmissionID),
    CONSTRAINT CK_Billing_Amount
        CHECK (Amount > 0),
    CONSTRAINT CK_Billing_Status
        CHECK (PaymentStatus IN ('Paid', 'Pending', 'Unpaid')),
    CONSTRAINT CK_Billing_Source
        CHECK (AppointmentID IS NOT NULL OR AdmissionID IS NOT NULL)
);
GO

CREATE UNIQUE INDEX UX_Billing_AppointmentID
ON Billing(AppointmentID)
WHERE AppointmentID IS NOT NULL;
GO

CREATE UNIQUE INDEX UX_Billing_AdmissionID
ON Billing(AdmissionID)
WHERE AdmissionID IS NOT NULL;
GO

USE HospitalManagementDB;
GO

/* =====================================================
   Insert Department Data
   ===================================================== */

INSERT INTO Department (DepartmentID, DepartmentName, Location)
VALUES
('D01', 'Cardiology', 'Block A, Floor 2'),
('D02', 'Orthopedics', 'Block B, Floor 1'),
('D03', 'Pediatrics', 'Block A, Floor 3'),
('D04', 'Neurology', 'Block C, Floor 2');
GO

/* =====================================================
   Insert Patient Data
   ===================================================== */

INSERT INTO Patient (PatientID, FirstName, LastName, DOB, Gender, Phone, Address)
VALUES
('P001', 'Saman', 'Kumara', '1985-03-14', 'M', '0701112233', 'Colombo 5'),
('P002', 'Nadeesha', 'Wickrama', '1990-07-22', 'F', '0702223344', 'Kandy'),
('P003', 'Ishan', 'Gunawardena', '1978-11-05', 'M', '0703334455', 'Galle'),
('P004', 'Chamari', 'Rathnayake', '2000-01-30', 'F', '0704445566', 'Negombo'),
('P005', 'Tharindu', 'Senanayake', '1995-09-18', 'M', '0705556677', 'Kurunegala'),
('P006', 'Hasini', 'Abeywardena', '1988-05-09', 'F', '0706667788', 'Colombo 3');
GO

/* =====================================================
   Insert Doctor Data
   ===================================================== */

INSERT INTO Doctor (DoctorID, FirstName, LastName, Specialization, DepartmentID, Phone)
VALUES
('DR01', 'Nimal', 'Perera', 'Cardiologist', 'D01', '0711234567'),
('DR02', 'Anusha', 'Silva', 'Orthopedic Surgeon', 'D02', '0772345678'),
('DR03', 'Kasun', 'Fernando', 'Pediatrician', 'D03', '0763456789'),
('DR04', 'Dilani', 'Jayasuriya', 'Neurologist', 'D04', '0754567890'),
('DR05', 'Ruwan', 'Bandara', 'Cardiologist', 'D01', '0715678901');
GO

/* =====================================================
   Insert Appointment Data
   ===================================================== */

INSERT INTO Appointment 
(AppointmentID, PatientID, DoctorID, AppointmentDate, AppointmentTime, Status)
VALUES
('A001', 'P001', 'DR01', '2026-06-01', '09:30', 'Completed'),
('A002', 'P002', 'DR02', '2026-06-01', '10:00', 'Completed'),
('A003', 'P003', 'DR03', '2026-06-02', '11:15', 'Cancelled'),
('A004', 'P004', 'DR04', '2026-06-03', '14:00', 'Scheduled'),
('A005', 'P005', 'DR01', '2026-06-03', '15:30', 'Completed'),
('A006', 'P006', 'DR05', '2026-06-04', '09:00', 'Scheduled');
GO

/* =====================================================
   Insert Admission Data
   ===================================================== */

INSERT INTO Admission 
(AdmissionID, PatientID, DoctorID, AdmissionDate, DischargeDate, WardNo)
VALUES
('AD01', 'P001', 'DR01', '2026-06-01', '2026-06-05', 'W101'),
('AD02', 'P003', 'DR03', '2026-06-02', '2026-06-04', 'W203'),
('AD03', 'P005', 'DR01', '2026-06-03', '2026-06-05', 'W102'),
('AD04', 'P006', 'DR05', '2026-06-04', '2026-06-06', 'W105');
GO

/* =====================================================
   Insert Prescription Data
   ===================================================== */

INSERT INTO Prescription 
(PrescriptionID, AppointmentID, MedicineName, Dosage, Duration)
VALUES
('PR01', 'A001', 'Atorvastatin', '20mg', '30 days'),
('PR02', 'A002', 'Ibuprofen', '400mg', '7 days'),
('PR03', 'A004', 'Paracetamol', '500mg', '5 days'),
('PR04', 'A005', 'Aspirin', '75mg', '30 days'),
('PR05', 'A006', 'Amoxicillin', '250mg', '10 days');
GO

/* =====================================================
   Insert Billing Data
   Note: B002 AdmissionID is set to NULL because AD02 belongs to P003.
   ===================================================== */

INSERT INTO Billing 
(BillID, PatientID, AppointmentID, AdmissionID, Amount, PaymentStatus, BillDate)
VALUES
('B001', 'P001', 'A001', 'AD01', 25000.00, 'Paid', '2026-06-05'),
('B002', 'P002', 'A002', NULL, 3500.00, 'Paid', '2026-06-01'),
('B003', 'P003', 'A003', 'AD02', 18000.00, 'Pending', '2026-06-04'),
('B004', 'P005', 'A005', 'AD03', 12000.00, 'Paid', '2026-06-03'),
('B005', 'P006', 'A006', 'AD04', 9500.00, 'Pending', '2026-06-04');
GO

/* =====================================================
Implement tables and constraints in SQL Server Express.
 ===================================================== */

/* 1. Check All Tables */

USE HospitalManagementDB;
GO

SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE'
ORDER BY TABLE_NAME;


/* 2. Check Row Counts */
USE HospitalManagementDB;
GO

SELECT 'Department' AS TableName, COUNT(*) AS TotalRows FROM Department
UNION ALL
SELECT 'Doctor', COUNT(*) FROM Doctor
UNION ALL
SELECT 'Patient', COUNT(*) FROM Patient
UNION ALL
SELECT 'Appointment', COUNT(*) FROM Appointment
UNION ALL
SELECT 'Admission', COUNT(*) FROM Admission
UNION ALL
SELECT 'Prescription', COUNT(*) FROM Prescription
UNION ALL
SELECT 'Billing', COUNT(*) FROM Billing;


/* 3. Check Foreign Keys */
USE HospitalManagementDB;
GO

SELECT 
    fk.name AS ForeignKeyName,
    parent.name AS ChildTable,
    ref.name AS ParentTable
FROM sys.foreign_keys fk
INNER JOIN sys.tables parent 
    ON fk.parent_object_id = parent.object_id
INNER JOIN sys.tables ref 
    ON fk.referenced_object_id = ref.object_id
ORDER BY ChildTable;


/* 4. Check Billing Patient Matching */
USE HospitalManagementDB;
GO

SELECT
    b.BillID,
    b.PatientID AS BillingPatient,
    a.PatientID AS AppointmentPatient,
    ad.PatientID AS AdmissionPatient,
    CASE
        WHEN 
            (a.PatientID IS NULL OR b.PatientID = a.PatientID)
            AND
            (ad.PatientID IS NULL OR b.PatientID = ad.PatientID)
        THEN 'Matched'
        ELSE 'Mismatch'
    END AS PatientMatchStatus
FROM Billing b
LEFT JOIN Appointment a
    ON b.AppointmentID = a.AppointmentID
LEFT JOIN Admission ad
    ON b.AdmissionID = ad.AdmissionID;


/* =================================
SQL Queries for Task 1
===================================*/

/* 1. Insert Query */
USE HospitalManagementDB;
GO

INSERT INTO Patient (PatientID, FirstName, LastName, DOB, Gender, Phone, Address)
VALUES ('P007', 'Dinuka', 'Fernando', '1999-08-22', 'M', '0707778899', 'Matara');


/* 2. Wildcard Query */
USE HospitalManagementDB;
GO

SELECT PatientID, FirstName, LastName, Phone, Address
FROM Patient
WHERE FirstName LIKE 'S%';


/* 3. Aggregate Query */
USE HospitalManagementDB;
GO

SELECT 
    PaymentStatus,
    COUNT(BillID) AS TotalBills,
    SUM(Amount) AS TotalAmount,
    AVG(Amount) AS AverageBillAmount
FROM Billing
GROUP BY PaymentStatus;


/* 4. Join Query – Appointment Report */
USE HospitalManagementDB;
GO

SELECT 
    a.AppointmentID,
    p.FirstName + ' ' + p.LastName AS PatientName,
    d.FirstName + ' ' + d.LastName AS DoctorName,
    dep.DepartmentName,
    a.AppointmentDate,
    a.AppointmentTime,
    a.Status
FROM Appointment a
INNER JOIN Patient p 
    ON a.PatientID = p.PatientID
INNER JOIN Doctor d 
    ON a.DoctorID = d.DoctorID
INNER JOIN Department dep 
    ON d.DepartmentID = dep.DepartmentID
ORDER BY a.AppointmentDate, a.AppointmentTime;


/* 5. Join Query – Prescription Report */
USE HospitalManagementDB;
GO

SELECT 
    pr.PrescriptionID,
    p.FirstName + ' ' + p.LastName AS PatientName,
    d.FirstName + ' ' + d.LastName AS DoctorName,
    pr.MedicineName,
    pr.Dosage,
    pr.Duration
FROM Prescription pr
INNER JOIN Appointment a 
    ON pr.AppointmentID = a.AppointmentID
INNER JOIN Patient p 
    ON a.PatientID = p.PatientID
INNER JOIN Doctor d 
    ON a.DoctorID = d.DoctorID
ORDER BY pr.PrescriptionID;


/* 6. Join Query – Billing Report */
USE HospitalManagementDB;
GO

SELECT 
    b.BillID,
    p.FirstName + ' ' + p.LastName AS PatientName,
    b.Amount,
    b.PaymentStatus,
    b.BillDate,
    CASE 
        WHEN b.AppointmentID IS NOT NULL AND b.AdmissionID IS NOT NULL 
            THEN 'Appointment and Admission Bill'
        WHEN b.AppointmentID IS NOT NULL 
            THEN 'Appointment Bill'
        WHEN b.AdmissionID IS NOT NULL 
            THEN 'Admission Bill'
    END AS BillType
FROM Billing b
INNER JOIN Patient p 
    ON b.PatientID = p.PatientID
ORDER BY b.BillDate DESC;