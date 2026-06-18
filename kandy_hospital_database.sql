CREATE DATABASE KandyHospitalDatabase;
USE KandyHospitalDatabase;

-- =====================================================
-- Creating tables, inserting data, and viewing each table
-- =====================================================

-- Patient Table
CREATE TABLE Patient (
    PatientID INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    DOB DATE NOT NULL CHECK (DOB <= GETDATE()), -- Patient must be born in the past
    Contact VARCHAR(20) UNIQUE NOT NULL,
    Address VARCHAR(200) NOT NULL
);

INSERT INTO Patient VALUES
    (1,'Amal Perera','1985-04-12','0771234567','Kandy'),
    (2,'Nimali Silva','1990-06-22','0719876543','Colombo'),
    (3,'Ruwan Jayasuriya','1975-09-01','0723456789','Galle'),
    (4,'Kasun Fernando','1988-11-18','0754567890','Matara'),
    (5,'Anjali de Silva','1995-02-05','0702345678','Negombo'),
    (6,'Sahan Rathnayake','1982-08-14','0776543210','Kandy'),
    (7,'Pavani Ekanayake','1993-12-09','0741237890','Kurunegala'),
    (8,'Tharindu Bandara','1998-03-20','0767890123','Jaffna');

SELECT * FROM Patient;

-- Doctor Table
CREATE TABLE Doctor (
    DoctorID INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Specialty VARCHAR(50) NOT NULL,
    Contact VARCHAR(20) UNIQUE NOT NULL
);

INSERT INTO Doctor VALUES
    (101,'Dr. Sunil Wijesinghe','Cardiology','0112223344'),
    (102,'Dr. Malathi Perera','Neurology','0112233445'),
    (103,'Dr. Nalin Abeywardena','Orthopedics','0113344556'),
    (104,'Dr. Rashmi Fonseka','Pediatrics','0114455667'),
    (105,'Dr. Chamara Jayasinghe','General Medicine','0115566778'),
    (106,'Dr. Udara Senanayake','Dermatology','0116677889'),
    (107,'Dr. Surangi Dias','ENT','0117788990'),
    (108,'Dr. Harsha Karunaratne','Oncology','0118899001');

SELECT * FROM Doctor;

-- Nurse Table
CREATE TABLE Nurse (
    NurseID INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Contact VARCHAR(20) UNIQUE NOT NULL
);

INSERT INTO Nurse VALUES
    (201,'Nurse Kumari','0711111111'),
    (202,'Nurse Sanduni','0712222222'),
    (203,'Nurse Priyanthi','0713333333'),
    (204,'Nurse Gayan','0714444444'),
    (205,'Nurse Dilini','0715555555'),
    (206,'Nurse Sameera','0716666666'),
    (207,'Nurse Ishara','0717777777'),
    (208,'Nurse Manoj','0718888888');

SELECT * FROM Nurse;

-- Appointment Table
CREATE TABLE Appointment (
    AppointmentID INT PRIMARY KEY,
    PatientID INT NOT NULL FOREIGN KEY REFERENCES Patient(PatientID),
    DoctorID INT NOT NULL FOREIGN KEY REFERENCES Doctor(DoctorID),
    Date DATE NOT NULL CHECK (Date >= GETDATE()), -- Future or today's date only
    Time TIME NOT NULL,
    Room VARCHAR(20),
    Status VARCHAR(20) CHECK (Status IN ('Scheduled','Completed','Cancelled')) -- Only valid statuses allowed
);

INSERT INTO Appointment VALUES
    (301,1,101,'2025-10-17','09:00:00','A101','Scheduled'),
    (302,2,102,'2025-10-18','10:30:00','B202','Completed'),
    (303,3,103,'2025-10-19','11:00:00','C303','Scheduled'),
    (304,4,104,'2025-10-20','14:00:00','D404','Cancelled'),
    (305,5,105,'2025-10-21','15:30:00','E505','Scheduled'),
    (306,6,106,'2025-10-22','09:30:00','F606','Completed'),
    (307,7,107,'2025-10-23','13:00:00','G707','Scheduled'),
    (308,8,108,'2025-10-25','16:00:00','H808','Scheduled');

SELECT * FROM Appointment;

-- Appointment_Nurse (Many-to-Many)
CREATE TABLE Appointment_Nurse (
    AppointmentID INT NOT NULL FOREIGN KEY REFERENCES Appointment(AppointmentID),
    NurseID INT NOT NULL FOREIGN KEY REFERENCES Nurse(NurseID),
    PRIMARY KEY (AppointmentID, NurseID)
);

INSERT INTO Appointment_Nurse VALUES
    (301,201),
    (301,202),
    (302,203),
    (303,204),
    (304,205),
    (305,206),
    (306,207),
    (307,208);

SELECT * FROM Appointment_Nurse;

-- Treatment Table
CREATE TABLE Treatment (
    TreatmentID INT PRIMARY KEY,
    AppointmentID INT UNIQUE NOT NULL FOREIGN KEY REFERENCES Appointment(AppointmentID),
    Diagnosis VARCHAR(200) NOT NULL,
    Prescription VARCHAR(200)
);

INSERT INTO Treatment VALUES
    (401,301,'Chest pain','Aspirin 100mg daily'),
    (402,302,'Migraine','Paracetamol + rest'),
    (403,303,'Knee fracture','Plaster cast'),
    (404,304,'Fever','Antibiotics course'),
    (405,305,'Diabetes checkup','Insulin'),
    (406,306,'Skin rash','Topical cream'),
    (407,307,'Hearing loss','ENT tests'),
    (408,308,'Tumor check','Chemotherapy');

SELECT * FROM Treatment;

-- Treatment_XRay
CREATE TABLE Treatment_XRay (
    XRayID INT PRIMARY KEY,
    TreatmentID INT NOT NULL FOREIGN KEY REFERENCES Treatment(TreatmentID),
    XRayType VARCHAR(50) NOT NULL,
    FileLocation VARCHAR(200) NOT NULL
);

INSERT INTO Treatment_XRay VALUES
    (501,401,'Chest X-Ray','/xray/chest1.png'),
    (502,402,'Head MRI','/xray/head1.png'),
    (503,403,'Knee X-Ray','/xray/knee1.png'),
    (504,404,'Blood Test','/lab/blood1.pdf'),
    (505,405,'Eye Scan','/scan/eye1.png'),
    (506,406,'Skin Biopsy','/lab/skin1.pdf'),
    (507,407,'Ear Scan','/scan/ear1.png'),
    (508,408,'CT Scan','/scan/ct1.png');

SELECT * FROM Treatment_XRay;

-- Medicine Table
CREATE TABLE Medicine (
    MedID INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Provider VARCHAR(100) NOT NULL,
    Price DECIMAL(10,2) NOT NULL CHECK (Price > 0), -- Price must be positive
    Stock INT NOT NULL CHECK (Stock >= 0)           -- Stock cannot be negative
);

INSERT INTO Medicine VALUES
    (601,'Aspirin','Cipla',50.00,1000),
    (602,'Paracetamol','Hemas',20.00,2000),
    (603,'Amoxicillin','Glaxo',80.00,1500),
    (604,'Ibuprofen','State Pharma',60.00,1200),
    (605,'Metformin','Astron',150.00,800),
    (606,'Insulin','Novo Nordisk',500.00,500),
    (607,'Cetirizine','Pharma Int.',40.00,600),
    (608,'Cisplatin','Roche',2000.00,300);

SELECT * FROM Medicine;

-- Treatment_Medicine
CREATE TABLE Treatment_Medicine (
    TreatmentID INT NOT NULL FOREIGN KEY REFERENCES Treatment(TreatmentID),
    MedID INT NOT NULL FOREIGN KEY REFERENCES Medicine(MedID),
    Dosage VARCHAR(50) NOT NULL,
    Frequency VARCHAR(50) NOT NULL,
    PRIMARY KEY (TreatmentID, MedID)
);

INSERT INTO Treatment_Medicine VALUES
    (401,601,'100mg','Once daily'),
    (402,602,'500mg','Twice daily'),
    (403,604,'200mg','Thrice daily'),
    (404,603,'250mg','Twice daily'),
    (405,606,'10 units','Morning'),
    (406,607,'10mg','Night'),
    (407,602,'500mg','Twice daily'),
    (408,608,'70mg','Weekly');

SELECT * FROM Treatment_Medicine;

-- ====================
-- View all the tables
-- ====================
SELECT * FROM Patient;
SELECT * FROM Doctor;
SELECT * FROM Nurse;
SELECT * FROM Appointment;
SELECT * FROM Appointment_Nurse;
SELECT * FROM Treatment;
SELECT * FROM Treatment_XRay;
SELECT * FROM Medicine;
SELECT * FROM Treatment_Medicine;

-- ==================================
-- Queries and Role-Based Reporting
-- ==================================

-- ============================================================
-- A. Patient Queries
-- ============================================================

-- 1. View all patients
-- Displays the list of all patients with their details.
-- Useful for administrators to verify records and for patients to confirm registration.
SELECT * FROM Patient;

-- 2. Show appointments of a specific patient
-- Displays appointment details of one patient with doctor info.
-- Useful for patients to check their visits.
SELECT A.AppointmentID, A.Date, A.Time, A.Room, A.Status, D.Name AS DoctorName
FROM Appointment AS A
JOIN Doctor D
    ON A.DoctorID = D.DoctorID
WHERE A.PatientID = 1;

-- 3. View prescribed medicines of a patient
-- Shows all medicines given to a patient via treatments.
-- Helps patients track their prescriptions and dosages.
SELECT P.Name AS PatientName, M.Name AS Medicine, TM.Dosage, TM.Frequency
FROM Treatment AS T
JOIN Treatment_Medicine AS TM
    ON T.TreatmentID = TM.TreatmentID
JOIN Medicine AS M
    ON TM.MedID = M.MedID
JOIN Appointment AS A
    ON T.AppointmentID = A.AppointmentID
JOIN Patient AS P
    ON A.PatientID = P.PatientID
WHERE P.PatientID = 1;

-- ============================================================
-- B. Doctor Queries
-- ============================================================

-- 4. Find doctors by specialty
-- Filters doctors by their specialty.
-- Useful for patients and admin to assign the correct doctor.
SELECT Name, Specialty, Contact
FROM Doctor
WHERE Specialty = 'Cardiology';

-- 5. See upcoming appointments for a doctor
-- Allows doctors to view their schedule.
-- Helps them plan their day and prepare for patients.
SELECT A.AppointmentID, P.Name AS PatientName, A.Date, A.Time, A.Status
FROM Appointment AS A
JOIN Patient AS P
    ON A.PatientID = P.PatientID
WHERE A.DoctorID = 101
ORDER BY A.Date, A.Time;

-- ============================================================
-- C. Nurse Queries
-- ============================================================

-- 6. Nurse's assigned appointments
-- Shows all appointments where a nurse is assisting.
-- Useful for workload management and shift planning.
SELECT N.Name AS NurseName, A.AppointmentID, A.Date, A.Time, P.Name AS PatientName, D.Name AS DoctorName
FROM Appointment_Nurse AS AN
JOIN Nurse AS N
    ON AN.NurseID = N.NurseID
JOIN Appointment AS A
    ON AN.AppointmentID = A.AppointmentID
JOIN Patient AS P
    ON A.PatientID = P.PatientID
JOIN Doctor AS D
    ON A.DoctorID = D.DoctorID
WHERE N.NurseID = 201;

-- ============================================================
-- D. Other Queries
-- ============================================================

-- 7. List all medicines with low stock
-- Identifies medicines with stock below a threshold.
-- Helps the pharmacy reorder supplies in time.
SELECT MedID, Name, Stock
FROM Medicine
WHERE Stock < 200;

-- 8. Find the most prescribed medicine
-- Identifies the most commonly prescribed medicine.
-- Helps pharmacy plan stock levels based on actual demand.
SELECT M.Name, COUNT(TM.MedID) AS TimesPrescribed
FROM Treatment_Medicine AS TM
JOIN Medicine AS M
    ON TM.MedID = M.MedID
GROUP BY M.Name
ORDER BY TimesPrescribed DESC;
