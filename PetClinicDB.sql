-- Pet Clinic Database Project
-- Portfolio-ready MySQL script
-- Recreates the database so the script can be run from start to finish.

DROP DATABASE IF EXISTS PetClinicDB;
CREATE DATABASE PetClinicDB;
USE PetClinicDB;

-- 1. Create OWNER table
CREATE TABLE OWNER (
    OwnerID INT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100),
    Street VARCHAR(100),
    City VARCHAR(50)
);

-- 2. Create OWNER_PHONE table for multiple phone numbers
CREATE TABLE OWNER_PHONE (
    OwnerID INT NOT NULL,
    Phone VARCHAR(20) NOT NULL,
    PRIMARY KEY (OwnerID, Phone),
    FOREIGN KEY (OwnerID) REFERENCES OWNER(OwnerID) ON DELETE CASCADE
);

-- 3. Create PET table
CREATE TABLE PET (
    PetID INT PRIMARY KEY,
    PetName VARCHAR(50) NOT NULL,
    Species VARCHAR(30) NOT NULL,
    Breed VARCHAR(30),
    DateOfBirth DATE NOT NULL,
    OwnerID INT NOT NULL,
    FOREIGN KEY (OwnerID) REFERENCES OWNER(OwnerID)
);

-- 4. Create VET table
CREATE TABLE VET (
    VetID INT PRIMARY KEY,
    VetName VARCHAR(100) NOT NULL,
    Specialization VARCHAR(50) NOT NULL,
    HireDate DATE NOT NULL,
    MonthlySalary DECIMAL(10,2) NOT NULL
);

-- 5. Create APPOINTMENT table
CREATE TABLE APPOINTMENT (
    AppointmentID INT PRIMARY KEY,
    ApptDate DATE NOT NULL,
    ApptTime TIME NOT NULL,
    Reason VARCHAR(100) NOT NULL,
    Fee DECIMAL(8,2) NOT NULL CHECK (Fee > 0),
    PetID INT NOT NULL,
    VetID INT NOT NULL,
    FOREIGN KEY (PetID) REFERENCES PET(PetID),
    FOREIGN KEY (VetID) REFERENCES VET(VetID)
);

-- 6. Create MEDICINE table
CREATE TABLE MEDICINE (
    MedicineCode VARCHAR(20) PRIMARY KEY,
    MedicineName VARCHAR(100) NOT NULL,
    UnitPrice DECIMAL(8,2) NOT NULL CHECK (UnitPrice > 0),
        QuantityInStock INT NOT NULL CHECK (QuantityInStock >= 0));

-- 7. Create PRESCRIPTION table for appointment medicines
CREATE TABLE PRESCRIPTION (
    AppointmentID INT NOT NULL,
    MedicineCode VARCHAR(20) NOT NULL,
    Dosage VARCHAR(50) NOT NULL,
    NumberOfDays INT NOT NULL,
    PRIMARY KEY (AppointmentID, MedicineCode),
    FOREIGN KEY (AppointmentID) REFERENCES APPOINTMENT(AppointmentID),
    FOREIGN KEY (MedicineCode) REFERENCES MEDICINE(MedicineCode)
);


-- OWNER RECORDS
INSERT INTO OWNER
(OwnerID, FirstName, LastName, Email, Street, City)
VALUES
(1001, 'Layan', 'Alotaibi', 'LnAlotaibi1001@Gmail.com', 'King Khalid Road', 'Riyadh'),
(1002, 'Norah', 'Alhomoud', 'Norah1002@Gmail.com', 'Al Urubah Road', 'Riyadh'),
(1003, 'ILYANA ', 'ALMAGHRABI', 'Ilyana1003@Gmail.com', 'Anas Bin Malik Road', 'Riyadh'),
(1004, 'WAHEEF', 'BN KHATHLAN', 'Waheef1004@Gmail.com', 'King Abdulaziz Road', 'Riyadh'),
(1005, 'Aryam ', 'Alanazi', 'Aryam1005@Gmail.com', 'Al Nakheel Street', 'Riyadh'),
(1006, 'Bayan ', 'Alotaibi', 'Bayan1006@Gmail.com', 'Prince Turki Bin Abdulaziz Al Awwal Road', 'Riyadh'),
(1007, 'Maha', 'Alsubaie', 'Maha1007@Gmail.com', 'King Salman Road', 'Riyadh');

-- OWNER_PHONE RECORDS
INSERT INTO OWNER_PHONE
(OwnerID, Phone)
VALUES
(1001, '0504440072'),
(1002, '0556244212'),
(1003, '0501220763'),
(1004, '0560825640'),
(1005, '0555128692'),
(1006, '0502685029'),
(1007, '0500587258');
 -- PET RECORDS
INSERT INTO PET
(PetID, PetName, Species, Breed, DateOfBirth, OwnerID)
VALUES
(2001, 'Simba', 'Cat', 'Persian', '2022-04-11', 1001),
(2002, 'Rocky', 'Dog', 'Bulldog', '2021-06-19', 1002),
(2003, 'Lily', 'Cat', 'Siamese', '2023-02-08', 1001),
(2004, 'Thor', 'Dog', 'German Shepherd', '2020-09-15', 1003),
(2005, 'Mochi', 'Rabbit', 'Holland Lop', '2022-12-20', 1004),
(2006, 'Sky', 'Bird', 'Cockatiel', '2023-05-14', 1005),
(2007, 'Ruby', 'Dog', 'Pomeranian', '2021-11-03', 1006),
(2008, 'Leo', 'Cat', 'British Shorthair', '2023-08-22', 1007),
(2009, 'Daisy', 'Dog', 'Golden Retriever', '2022-07-17', 1002);

-- VET RECORDS
INSERT INTO VET
(VetID, VetName, Specialization, HireDate, MonthlySalary)
VALUES
(3001, 'Dr. Maha Alotaibi', 'Dermatology', '2020-01-10', 15500.00),
(3002, 'Dr. Bandar Alshammari', 'Surgery', '2019-10-16', 19000.00),
(3003, 'Dr. Amal Alotaibi', 'Dentistry', '2021-05-20', 13600.00),
(3004, 'Dr. Nawaf Alanzi', 'Internal Medicine', '2018-11-25', 17500.00),
(3005, 'Dr. Sarah Alzahrani', 'General Practice', '2022-04-23', 13500.00),
(3006, 'Dr. Abdullah Almutairi', 'Bird Medicine', '2020-08-05', 14500.00);

-- APPOINTMENT RECORDS
INSERT INTO APPOINTMENT
(AppointmentID, ApptDate, ApptTime, Reason, Fee, PetID, VetID)
VALUES
(4001, '2026-09-03', '09:00:00', 'Skin examination', 180.00, 2001, 3001),
(4002, '2026-09-05', '10:30:00', 'General health checkup', 150.00, 2004, 3005),
(4003, '2026-09-08', '11:00:00', 'Dental examination', 220.00, 2003, 3003),
(4004, '2026-09-12', '13:00:00', 'Post-surgery checkup', 200.00, 2005, 3002),
(4005, '2026-09-17', '09:30:00', 'Digestive problem', 170.00, 2002, 3004),
(4006, '2026-09-21', '14:00:00', 'Vaccination visit', 130.00, 2006, 3005),
(4007, '2026-10-02', '10:00:00', 'Bird health examination', 160.00, 2006, 3006),
(4008, '2026-10-08', '12:30:00', 'Routine examination', 150.00, 2008, 3005),
(4009, '2026-10-15', '15:00:00', 'Ear infection examination', 190.00, 2009, 3001),
(4010, '2026-10-20', '09:00:00', 'General health checkup', 150.00, 2004, 3004);

-- MEDICINE RECORDS
INSERT INTO MEDICINE
(MedicineCode, MedicineName, UnitPrice, QuantityInStock)
VALUES
('PC1001', 'Vitamin Supplement', 43.00, 32),
('PC1002', 'Ear Cleaning Drops', 45.00, 22),
('PC1003', 'Anti-Itch Shampoo', 50.00, 16),
('PC1004', 'Joint Care Tablets', 70.00, 20),
('PC1005', 'Dental Cleaning Gel', 29.00, 30),
('PC1006', 'Flea Treatment Spray', 39.00, 28),
('PC1007', 'Bird Feather Vitamins', 49.00, 32),
('PC1008', 'Antiseptic Wound Gel', 36.00, 55);
-- PRESCRIPTION RECORDS
INSERT INTO PRESCRIPTION
(AppointmentID, MedicineCode, Dosage, NumberOfDays)
VALUES
(4001, 'PC1003', 'Apply once daily', 6),
(4001, 'PC1008', 'Apply twice daily', 4),
(4002, 'PC1002', 'Three drops twice daily', 7),
(4003, 'PC1004', 'One tablet twice daily', 10),
(4004, 'PC1002', 'Two drops once daily', 5),
(4005, 'PC1001', 'One dose daily with food', 7),
(4005, 'PC1006', 'Spray on affected area daily', 5),
(4006, 'PC1004', 'One tablet daily', 14),
(4007, 'PC1007', 'Mix one scoop with food daily', 10),
(4009, 'PC1005', 'Apply a small amount twice daily', 7),
(4010, 'PC1008', 'Apply to affected area daily', 3);


-- Query 1: Cats Sorted by Name
SELECT *
FROM PET
WHERE Species IN ('Cat')
ORDER BY PetName ASC;



-- Query 2: Pets and Their Owners
SELECT
   P.PetName,
   O.FirstName,
    O.LastName
FROM OWNER AS O
INNER JOIN PET AS P
   ON O.OwnerID = P.OwnerID;


-- Query 3: Appointments During a Selected Month
-- Selected month: September 2026

SELECT
    A.AppointmentID,
    A.ApptDate,
    P.PetName,
    V.VetName
FROM PET AS P
INNER JOIN APPOINTMENT AS A
    ON P.PetID = A.PetID
INNER JOIN VET AS V
    ON A.VetID = V.VetID
WHERE A.ApptDate >= '2026-09-01'
  AND A.ApptDate < '2026-10-01'
ORDER BY A.ApptDate ASC;

-- Query 4: Low Stock Medicines
SELECT *
FROM MEDICINE
WHERE QuantityInStock < 20;
