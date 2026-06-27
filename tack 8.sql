CREATE TABLE PharmCompany (
    CompanyName VARCHAR(100) PRIMARY KEY,
    Address     VARCHAR(200),
    Phone       VARCHAR(20)
);
---------------------------------------------
CREATE TABLE Doctor (
    DoctorID        INT PRIMARY KEY,
    Name            VARCHAR(100),
    gmail           VARCHAR(100),
    Phone           VARCHAR(20),
    Specialty       VARCHAR(100),
    YearsExperience INT
);
-----------------------------------------------
CREATE TABLE Patient (
    UR_Number    INT PRIMARY KEY,
    Name         VARCHAR(100),
    Address      VARCHAR(200),
    Age          INT,
    gmail        VARCHAR(100),
    Phone        VARCHAR(20),
    Medicare     VARCHAR(50),
    DoctorID     INT FOREIGN KEY REFERENCES Doctor(DoctorID)
);
------------------------------------------------
CREATE TABLE Drug (
    DrugID      INT PRIMARY KEY,
    TradeName   VARCHAR(100),
    Strength    VARCHAR(50),
    CompanyName VARCHAR(100),
    FOREIGN KEY (CompanyName) REFERENCES PharmCompany(CompanyName)
        ON DELETE CASCADE
);
-----------------------------------------------
CREATE TABLE Prescription (
    PrescriptionID INT PRIMARY KEY,
    UR_Number      INT FOREIGN KEY REFERENCES Patient(UR_Number),
    DoctorID       INT FOREIGN KEY REFERENCES Doctor(DoctorID),
    DrugID         INT FOREIGN KEY REFERENCES Drug(DrugID),
    Date           DATE,
    Quantity       INT
);
----------------------------------
-- داتا تجريبيه يابشمهندس احمد  AI 
-- بيانات شركات الأدوية
INSERT INTO PharmCompany VALUES
('Pfizer',     '235 East 42nd St, New York', '0211111111'),
('Novartis',   '250 Water St, New York',     '0222222222'),
('AstraZeneca','1 Medimmune Way, Maryland',  '0233333333');

-- بيانات الأطباء
INSERT INTO Doctor VALUES
(1, 'Dr. Ahmed Ali',    'ahmed@gmail.com',  '0411111111', 'Cardiology',    8),
(2, 'Dr. Sara Smith',   'sara@gmail.com',   '0422222222', 'Dermatology',   3),
(3, 'Dr. John Brown',   'john@gmail.com',   '0433333333', 'Oncology',      10),
(4, 'Dr. Mona Khaled',  'mona@gmail.com',   '0444444444', 'Cardiology',    6),
(5, 'Dr. Chris Wilson', 'chris@gmail.com',  '0455555555', 'Neurology',     2),
(6, 'Dr. Layla Hassan', 'layla@gmail.com',  '0466666666', 'Dermatology',   7);

-- بيانات المرضى
INSERT INTO Patient VALUES
(1001, 'Ali Mohamed',   'Geelong',    28, 'ali@gmail.com',   '0411000001', 'MC001', 1),
(1002, 'Nour Ahmed',    'Melbourne',  35, 'nour@gmail.com',  '0411000002', 'MC002', 1),
(1003, 'Sara Hassan',   'Sydney',     22, NULL,              '0411000003', NULL,    2),
(1004, 'John Smith',    'Geelong',    25, 'jsmith@gmail.com','0411000004', 'MC004', 2),
(1005, 'Layla Omar',    'Geelong',    19, NULL,              '0411000005', 'MC005', 3),
(1006, 'Mohamed Tarek', 'Melbourne',  45, 'mtarek@gmail.com','0411000006', 'MC006', 3),
(1007, 'Hana Ali',      'Geelong',    30, 'hana@gmail.com',  '0411000007', NULL,    4),
(1008, 'Omar Samir',    'Brisbane',   25, NULL,              '0411000008', 'MC008', 4),
(1009, 'Rania Khalil',  'Geelong',    18, 'rania@gmail.com', '0411000009', 'MC009', 5),
(1010, 'Karim Fawzy',   'Melbourne',  55, 'karim@gmail.com', '0411000010', 'MC010', 6);

-- بيانات الأدوية
INSERT INTO Drug VALUES
(1, 'Panadol',   '500mg', 'Pfizer'),
(2, 'Amoxil',    '250mg', 'Pfizer'),
(3, 'Lipitor',   '10mg',  'Novartis'),
(4, 'Voltaren',  '75mg',  'AstraZeneca'),
(5, 'Nexium',    '20mg',  'AstraZeneca');

-- بيانات الوصفات الطبية
INSERT INTO Prescription VALUES
(1, 1001, 1, 1, '2024-01-10', 2),
(2, 1002, 1, 3, '2024-01-15', 1),
(3, 1003, 2, 2, '2024-02-01', 3),
(4, 1005, 3, 4, '2024-02-10', 2),
(5, 1006, 3, 5, '2024-02-20', 1),
(6, 1007, 4, 1, '2024-03-01', 4),
(7, 1009, 5, 2, '2024-03-15', 2),
(8, 1010, 6, 3, '2024-03-20', 1);


------------------------------------------------
SELECT * FROM Doctor;

SELECT * FROM Patient
ORDER BY Age ASC;

SELECT * FROM Patient
ORDER BY UR_Number
OFFSET 4 ROWS FETCH NEXT 10 ROWS ONLY;

SELECT TOP 5 * FROM Doctor;

SELECT DISTINCT Address FROM Patient;

SELECT * FROM Patient
WHERE Age = 25;

SELECT * FROM Patient
WHERE gmail IS NULL;

SELECT * FROM Doctor
WHERE YearsExperience > 5
AND Specialty = 'Cardiology';

SELECT * FROM Doctor
WHERE Specialty IN ('Dermatology', 'Oncology');

SELECT * FROM Patient
WHERE Age BETWEEN 18 AND 30;

SELECT * FROM Doctor
WHERE Name LIKE 'Dr.%';

SELECT Name AS DoctorName, gmail AS Doctorgmail
FROM Doctor;

SELECT p.PrescriptionID, p.Date, p.Quantity,
       pt.Name AS PatientName
FROM Prescription p
JOIN Patient pt ON p.UR_Number = pt.UR_Number;

SELECT Address AS City, COUNT(*) AS PatientCount
FROM Patient
GROUP BY Address;

SELECT Address AS City, COUNT(*) AS PatientCount
FROM Patient
GROUP BY Address
HAVING COUNT(*) > 3;

SELECT * FROM Patient pt
WHERE EXISTS (
    SELECT 1 FROM Prescription p
    WHERE p.UR_Number = pt.UR_Number
);

SELECT Name, 'Doctor' AS Role FROM Doctor
UNION
SELECT Name, 'Patient' AS Role FROM Patient;

INSERT INTO Doctor (DoctorID, Name, gmail, Phone, Specialty, YearsExperience)
VALUES (101, 'Dr. Ahmed Ali', 'ahmed@gmail.com',
        '01014145662', 'Cardiology', 8);

INSERT INTO Patient (UR_Number, Name, Address, Age, gmail, Phone, Medicare, DoctorID)
VALUES
(1011, 'Sara Mohamed', 'Melbourne', 28, 'sara@gmail.com',  '0411111111', 'MC011', 1),
(1012, 'John Smith',   'Geelong',   35, 'john@gmail.com',  '0422222222', 'MC012', 1),
(1013, 'Nour Hassan',  'Sydney',    22,  NULL,              '0433333333',  NULL,   2);

UPDATE Doctor
SET Phone = '0499999999'
WHERE DoctorID = 1;

UPDATE pt
SET pt.Address = 'Geelong'
FROM Patient pt
JOIN Prescription p ON pt.UR_Number = p.UR_Number
WHERE p.DoctorID = 1;

DELETE FROM Patient
WHERE UR_Number = 1013;

BEGIN TRANSACTION;
    INSERT INTO Doctor (DoctorID, Name, gmail, Phone, Specialty, YearsExperience)
    VALUES (102, 'Dr. Mona Khaled', 'mona@gmail.com',
            '0455555555', 'Oncology', 12);

    INSERT INTO Patient (UR_Number, Name, Address, Age, gmail, Phone, Medicare, DoctorID)
    VALUES (1014, 'Ali Hassan', 'Geelong', 45,
            'ali@gmail.com', '0466666666', 'MC014', 102);

    IF @@ERROR <> 0
        ROLLBACK TRANSACTION;
    ELSE
        COMMIT TRANSACTION;