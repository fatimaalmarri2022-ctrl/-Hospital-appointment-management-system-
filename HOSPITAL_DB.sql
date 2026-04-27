CREATE DATABASE IF NOT EXISTS Hospital; 
USE Hospital;

-- 1. Create SystemAdministrator  
CREATE TABLE SystemAdministrator(
    AdminID INT PRIMARY KEY,
    Name VARCHAR(100),
    Username VARCHAR(50),
    Password VARCHAR(50)
);

-- 2. Create Department 
CREATE TABLE Department(
    DepartmentID INT PRIMARY KEY,
    Name VARCHAR(100),
    HeadDoctorID INT -- FK will be added later
);

-- 3. Create Doctor 
CREATE TABLE Doctor (
    DoctorID INT PRIMARY KEY,
    FName VARCHAR(50),
    LName VARCHAR(50),
    Specialization VARCHAR(100),
    DepartmentID INT, -- FK will be added later
    Schedule TEXT,
    AdminID INT,
    FOREIGN KEY (AdminID) REFERENCES SystemAdministrator(AdminID)
);

-- 4. Now add the circular foreign keys
ALTER TABLE Department ADD FOREIGN KEY (HeadDoctorID) REFERENCES Doctor(DoctorID);
ALTER TABLE Doctor ADD FOREIGN KEY (DepartmentID) REFERENCES Department(DepartmentID);

-- 5. Create Patient
CREATE TABLE Patient (
    PatientID INT PRIMARY KEY,
    Name VARCHAR(100),
    DateOfBirth DATE,
    ContactInfo VARCHAR(255),
    MedicalHistory TEXT,
    AdminID INT,
    FOREIGN KEY (AdminID) REFERENCES SystemAdministrator(AdminID)
);

-- 6. Create Appointment
CREATE TABLE Appointment (
    AppointmentID INT PRIMARY KEY,
    DateTime DATETIME,
    DoctorID INT,
    PatientID INT,
    Status VARCHAR(20), 
    FOREIGN KEY (DoctorID) REFERENCES Doctor(DoctorID),
    FOREIGN KEY (PatientID) REFERENCES Patient(PatientID)
);

-- 7. Create MedicalRecord
CREATE TABLE MedicalRecord (
    RecordID INT PRIMARY KEY,
    PatientID INT UNIQUE, 
    DoctorID INT,
    Details TEXT,
    FOREIGN KEY (PatientID) REFERENCES Patient(PatientID),
    FOREIGN KEY (DoctorID) REFERENCES Doctor(DoctorID)
);

-- 8. Create Prescription
CREATE TABLE Prescription (
    PrescriptionID INT PRIMARY KEY,
    PatientID INT,
    DoctorID INT,
    Medications TEXT,
    Dosage VARCHAR(50),
    Frequency VARCHAR(50),
    Duration VARCHAR(50),
    FOREIGN KEY (PatientID) REFERENCES Patient(PatientID),
    FOREIGN KEY (DoctorID) REFERENCES Doctor(DoctorID)
);

-- 9. Create MedicalTest
CREATE TABLE MedicalTest (
    TestID INT PRIMARY KEY,
    TestType VARCHAR(100),
    PatientID INT,
    TestDate DATE,
    Results TEXT,
    DoctorID INT,
    FOREIGN KEY (PatientID) REFERENCES Patient(PatientID),
    FOREIGN KEY (DoctorID) REFERENCES Doctor(DoctorID)
);

-- Insert Queries
INSERT INTO SystemAdministrator (AdminID, Name, Username, Password) VALUES
(1, 'Sara Al-Mutairi', 'sara_admin', 'pass123'),
(2, 'Mohammed Al-Qahtani', 'moh_admin', 'secure456'),
(3, 'Huda Al-Faisal', 'huda_admin', 'admin789'),
(4, 'Fahad Al-Ajmi', 'fahad_admin', 'fpass321'),
(5, 'Amal Al-Otaibi', 'amal_admin', 'adminpass'),
(6, 'Rana Al-Sabah', 'rana_admin', 'welcome123'),
(7, 'Salem Al-Rashid', 'salem_admin', 'rashid007');

INSERT INTO Department (DepartmentID, Name, HeadDoctorID) VALUES
(1, 'Dental', NULL),
(2, 'Eye Care', NULL),
(3, 'General Medicine', NULL),
(4, 'Cardiology', NULL),
(5, 'Orthopedics', NULL),
(6, 'Dermatology', NULL),
(7, 'Pediatrics', NULL);

INSERT INTO Doctor (DoctorID, FName, LName, Specialization, DepartmentID, Schedule, AdminID) VALUES
(101, 'Ali', 'Al-Faraj', 'Dentist', 1, 'Sun-Tue 9am-1pm', 1),
(102, 'Reem', 'Al-Dosari', 'Ophthalmologist', 2, 'Mon-Wed 10am-2pm', 2),
(103, 'Khalid', 'Al-Salem', 'General Physician', 3, 'Daily 8am-12pm', 3),
(104, 'Noura', 'Al-Ruwaili', 'Cardiologist', 4, 'Sun-Thu 11am-3pm', 4),
(105, 'Yousef', 'Al-Qahtani', 'Orthopedic Surgeon', 5, 'Tue-Fri 9am-1pm', 5),
(106, 'Maha', 'Al-Otaibi', 'Dermatologist', 6, 'Mon-Thu 10am-1pm', 6),
(107, 'Ibrahim', 'Al-Shahrani', 'Pediatrician', 7, 'Sat-Wed 9am-12pm', 7);

--  Now update Department with HeadDoctorIDs
UPDATE Department SET HeadDoctorID = 101 WHERE DepartmentID = 1;
UPDATE Department SET HeadDoctorID = 102 WHERE DepartmentID = 2;
UPDATE Department SET HeadDoctorID = 103 WHERE DepartmentID = 3;
UPDATE Department SET HeadDoctorID = 104 WHERE DepartmentID = 4;
UPDATE Department SET HeadDoctorID = 105 WHERE DepartmentID = 5;
UPDATE Department SET HeadDoctorID = 106 WHERE DepartmentID = 6;
UPDATE Department SET HeadDoctorID = 107 WHERE DepartmentID = 7;

INSERT INTO Patient (PatientID, Name, DateOfBirth, ContactInfo, MedicalHistory, AdminID) VALUES
(201, 'Laila Al-Mutairi', '1990-05-15', '0551234567', 'Allergic to penicillin', 1),
(202, 'Faisal Al-Qahtani', '1985-11-22', '0552345678', 'Diabetic', 2),
(203, 'Nadia Al-Fahad', '2000-01-10', '0553456789', 'Asthma', 3),
(204, 'Omar Al-Dabbagh', '1975-03-30', '0554567890', 'High blood pressure', 4),
(205, 'Amira Al-Rashid', '1995-06-18', '0555678901', 'None', 5),
(206, 'Salman Al-Shamrani', '1989-09-12', '0556789012', 'Chronic back pain', 6),
(207, 'Hind Al-Sabah', '2002-08-27', '0557890123', 'Peanut allergy', 7);

INSERT INTO Appointment (AppointmentID, DateTime, DoctorID, PatientID, Status) VALUES
(301, '2025-04-06 09:00:00', 101, 201, 'Confirmed'),
(302, '2025-04-06 10:00:00', 102, 202, 'Pending'),
(303, '2025-04-07 08:30:00', 103, 203, 'Confirmed'),
(304, '2025-04-08 11:00:00', 104, 204, 'Cancelled'),
(305, '2025-04-09 09:30:00', 105, 205, 'Confirmed'),
(306, '2025-04-10 10:15:00', 106, 206, 'Pending'),
(307, '2025-04-11 08:45:00', 107, 207, 'Confirmed');

INSERT INTO MedicalRecord (RecordID, PatientID, DoctorID, Details) VALUES
(401, 201, 101, 'Dental cleaning and cavity treatment'),
(402, 202, 102, 'Eye test and new glasses prescribed'),
(403, 203, 103, 'Regular check-up, asthma stable'),
(404, 204, 104, 'EKG test, mild arrhythmia noted'),
(405, 205, 103, 'No major issues, general wellness check'),
(406, 206, 105, 'Physical therapy for back pain'),
(407, 207, 106, 'Skin rash treated, allergy confirmed');

INSERT INTO Prescription (PrescriptionID, PatientID, DoctorID, Medications, Dosage, Frequency, Duration) VALUES
(501, 201, 101, 'Amoxicillin', '500mg', 'Twice daily', '7 days'),
(502, 202, 102, 'Eye Drops', '2 drops', 'Three times daily', '5 days'),
(503, 203, 103, 'Salbutamol', '1 puff', 'As needed', '30 days'),
(504, 204, 104, 'Aspirin', '81mg', 'Once daily', '90 days'),
(505, 205, 103, 'Vitamin D', '1000 IU', 'Once daily', '60 days'),
(506, 206, 105, 'Ibuprofen', '400mg', 'Three times daily', '10 days'),
(507, 207, 106, 'Antihistamine cream', 'Apply to rash', 'Twice daily', '7 days');

INSERT INTO MedicalTest (TestID, TestType, PatientID, TestDate, Results, DoctorID) VALUES
(601, 'Blood Test', 201, '2025-04-02', 'Normal levels', 103),
(602, 'Eye Scan', 202, '2025-04-03', 'Slight astigmatism', 102),
(603, 'X-Ray', 203, '2025-04-01', 'No issues', 105),
(604, 'ECG', 204, '2025-04-02', 'Mild irregularity', 104),
(605, 'Skin Biopsy', 205, '2025-04-04', 'Benign', 106),
(606, 'Dental X-Ray', 206, '2025-04-05', 'Cavities found', 101),
(607, 'Allergy Test', 207, '2025-04-01', 'Peanut allergy confirmed', 106);


-- Simple Query(IN)
select *
From Doctor 
where  Specialization in ('Ophthalmologist','General Physician','Cardiologist' );

-- Complex Query (Exist)
select *
From Appointment
where exists (select PatientID From Patient where Patient.PatientID=Appointment.PatientID);

-- Complex query (aggragation)
SELECT doc.FName, doc.LName, COUNT(prescription.PrescriptionID) AS TotalPrescriptions FROM  Doctor doc
LEFT JOIN 
    Prescription prescription ON doc.DoctorID = prescription.DoctorID
GROUP BY 
    doc.DoctorID, doc.FName, doc.LName;

-- Stored procedures 

Delimiter $$
Create procedure CheckConfirmed()
begin
select * from Appointment where status='Confirmed';
end  $$
Delimiter ;

call CheckConfirmed();

-- Simple Query (Between)
SELECT * 
FROM Patient
WHERE DateOfBirth BETWEEN '1985-01-01' AND '1995-12-31';

-- Complex Query (Union)
SELECT PatientID 
FROM Appointment
UNION
SELECT PatientID 
FROM MedicalTest;

-- Complex Query (Having & Group By)
SELECT FName
FROM Doctor
GROUP BY FName
HAVING FName > 'K'
ORDER BY FName;

-- Complex Query (Any)
SELECT FName, LName 
FROM Doctor
WHERE DepartmentID = ANY (SELECT DepartmentID FROM Doctor WHERE Specialization = 'Cardiologist');



 -- SIMPLE QUERY (ORDERED BY):
SELECT *
FROM Patient
ORDER BY Name ASC;

-- COMPLEX QUERY (JOIN):
SELECT Doctor.FName, Doctor.LName, Appointment.DateTime
FROM Doctor
JOIN Appointment ON Doctor.DoctorID = Appointment.DoctorID
WHERE Appointment.Status = 'Confirmed';

-- COMPLEX QUERY (NESTED QUERY):
SELECT Name 
FROM Patient 
WHERE PatientID IN (
    SELECT PatientID 
    FROM MedicalTest 
    WHERE TestType = 'X-Ray'
);

-- SIMPLE QUERY(UPDATE):
-- (UPDATE)
UPDATE Doctor
SET FName = 'Ahmed', LName = 'Al-Mansour'
WHERE DoctorID = 101;

UPDATE Appointment
SET Status = 'Cancelled'
WHERE AppointmentID = 301;
-- Resalt (UPDATE):
SELECT * FROM Doctor
WHERE DoctorID = 101;

SELECT * FROM Appointment
WHERE AppointmentID = 301;

-- COMPLEX QUERY (TRIGGER + TEST TRIGGER):
DELIMITER //
CREATE TRIGGER assign_department
BEFORE INSERT ON Doctor
FOR EACH ROW
BEGIN
    IF NEW.Specialization = 'Cardiologist' THEN
        SET NEW.DepartmentID = 4; -- Cardiology
    ELSEIF NEW.Specialization = 'Dentist' THEN
        SET NEW.DepartmentID = 1; -- Dental
    ELSEIF NEW.Specialization = 'Dermatologist' THEN
        SET NEW.DepartmentID = 6; -- Dermatology
    END IF;
END;
//
DELIMITER ;
-- TEST TRIGGER:

-- Insert a new doctor without specifying department:
INSERT INTO Doctor (DoctorID, FName, LName, Specialization, Schedule)
VALUES (108, 'Layla', 'Al-Harbi', 'Cardiologist', 'Mon-Wed 9am-1pm');

-- Check if DepartmentID was set to 4 (Cardiology)
SELECT * FROM Doctor WHERE DoctorID = 108;

-- COMPLEX QUERY (VIEW):
CREATE VIEW Cardiology_Doctors AS
SELECT FName, LName
FROM Doctor
WHERE DepartmentID = 4;
-- Resalt (VIEW):
SELECT * FROM Cardiology_Doctors;

-- simple Query like
SELECT *
FROM Doctor
WHERE Specialization LIKE '%ologist';

-- COMPLEX QUERY (INNER JOIN THAT IS SIMILAR TO INTERSECT)
SELECT A.PatientID
FROM Appointment A
INNER JOIN MedicalTest MT ON A.PatientID = MT.PatientID;

-- COMPLEX QUERY (EXCEPT)
SELECT PatientID
FROM Patient
WHERE PatientID NOT IN (
    SELECT PatientID FROM Appointment
);

-- ALL AND ANY
SELECT DoctorID
FROM Doctor
WHERE DoctorID > ALL (
    SELECT DoctorID
    FROM Doctor
    WHERE DepartmentID = 1
);