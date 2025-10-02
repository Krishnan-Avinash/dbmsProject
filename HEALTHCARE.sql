SHOW DATABASES;

USE CRM;

CREATE TABLE HOSPITALS (
    hospital_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    capacity INT,
    occupied_beds INT DEFAULT 0,
    ward_id INT,
    FOREIGN KEY (ward_id) REFERENCES wards(ward_id)
);

CREATE TABLE PATIENTS (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    age INT,
    hospital_id INT,
    admission_date DATE,
    discharge_date DATE,
    FOREIGN KEY (hospital_id) REFERENCES hospitals(hospital_id)
);

ALTER TABLE PATIENTS 
ALTER COLUMN DISCHARGE_DATE SET DEFAULT NULL;

SELECT * FROM WARDS;

INSERT INTO HOSPITALS (name, capacity, occupied_beds, ward_id) VALUES
-- General and ICU
('City General Hospital', 500, 420, 1),
('Metro Life Hospital', 350, 300, 2),
('Central ICU Hospital', 300, 250, 3),
('Advanced Care ICU', 280, 240, 4),

-- Emergency
('Green Valley Hospital', 400, 370, 5),
('Downtown Emergency Hospital', 380, 330, 6),

-- Maternity
('Sunrise Maternity Center', 250, 200, 7),
('Lotus Maternity & Women Care', 260, 210, 8),

-- Pediatric
('Children\'s Care Hospital', 300, 280, 9),
('Happy Kids Hospital', 280, 250, 10),

-- Oncology
('Hope Oncology Institute', 280, 240, 11),
('LifeLine Cancer Hospital', 300, 260, 12),

-- Burn Units
('Burn Trauma Center', 180, 150, 13),
('Phoenix Burn Hospital', 160, 130, 14),

-- Surgical
('Royal Surgical Hospital', 350, 310, 15),
('Advanced Surgical Institute', 320, 280, 16),

-- Isolation
('Isolation Specialty Hospital', 220, 180, 17),
('Quarantine & Isolation Center', 200, 150, 18),

-- Cardiology
('Heart Care Hospital', 320, 290, 19),
('Cardio Life Hospital', 300, 260, 20),

-- Neurology
('Brain & Neuro Hospital', 310, 270, 21),
('Neuro Plus Hospital', 290, 240, 22),

-- Dialysis
('Dialysis Care Center', 200, 170, 23),
('Renal Life Hospital', 210, 180, 24),

-- Orthopedic
('Ortho Plus Hospital', 330, 300, 25),
('Bone & Joint Hospital', 310, 270, 26),

-- Psychiatric
('Psych Wellness Hospital', 250, 200, 27),
('Mind Care Institute', 240, 190, 28),

-- VIP + Specialty
('VIP Medical Suites', 150, 100, 29),
('Luxury Health Hospital', 140, 90, 30),
('Rehab & Recovery Hospital', 270, 220, 31),
('Infectious Diseases Hospital', 280, 230, 32),
('Golden Age Geriatric Hospital', 260, 210, 33),
('High Dependency Hospital', 220, 190, 34),
('Observation & Day Care Hospital', 300, 260, 35),
('Post-Operative Care Hospital', 280, 240, 36),
('Trauma & Accident Care', 350, 320, 37),
('Neonatal ICU Center', 180, 150, 38),
('Palliative Care Hospital', 240, 200, 39);


INSERT INTO PATIENTS (name, age, hospital_id, admission_date, discharge_date) VALUES
('Aarav Sharma', 34, 161, '2025-08-01', '2025-08-10'),
('Priya Nair', 28, 162, '2025-08-05', '2025-08-15'),
('Rohan Gupta', 45, 163, '2025-08-07', NULL), -- still admitted
('Meera Iyer', 52, 164, '2025-08-09', '2025-08-18'),
('Karthik Reddy', 39, 165, '2025-08-11', NULL), 
('Neha Verma', 26, 166, '2025-08-12', '2025-08-20'),
('Aditya Menon', 60, 167, '2025-08-13', NULL), 
('Simran Kaur', 33, 168, '2025-08-14', '2025-08-21'),
('Vikram Desai', 47, 169, '2025-08-15', '2025-08-23'),
('Ananya Mukherjee', 19, 170, '2025-08-16', NULL),
('Rahul Singh', 55, 171, '2025-08-17', '2025-08-24'),
('Divya Patel', 42, 172, '2025-08-18', NULL),
('Arjun Joshi', 30, 173, '2025-08-19', '2025-08-25'),
('Sanya Malhotra', 37, 174, '2025-08-20', NULL),
('Nikhil Rao', 49, 175, '2025-08-21', NULL),
('Ritika Sen', 29, 176, '2025-08-22', '2025-08-28'),
('Manish Kapoor', 58, 177, '2025-08-23', NULL),
('Ishita Mehta', 24, 178, '2025-08-24', '2025-08-30'),
('Rajeev Bhatia', 62, 179, '2025-08-25', NULL),
('Tanya Kulkarni', 36, 180, '2025-08-26', '2025-09-02');



SELECT * FROM HOSPITALS;

SHOW TABLES;

SELECT * FROM HOSPITALS;

SET SQL_SAFE_UPDATES = 1;

DELETE FROM patients;
ALTER TABLE patients AUTO_INCREMENT = 1;

DELETE FROM hospitals;
ALTER TABLE hospitals AUTO_INCREMENT = 1;

INSERT INTO hospitals (name, capacity, occupied_beds, ward_id) VALUES
('City General Hospital', 200, 120, 1),
('Green Valley Hospital', 150, 90, 2),
('Sunrise Medical Center', 100, 60, 3),
('Lakeside Hospital', 180, 100, 4),
('Metro Health Clinic', 120, 70, 5),
('Riverbend Hospital', 160, 110, 6),
('Hilltop Medical Center', 140, 80, 7),
('Downtown Emergency Hospital', 220, 150, 8),
('Westend Community Hospital', 130, 85, 9),
('Eastside General Hospital', 170, 95, 10);


SELECT * FROM PATIENTS;
INSERT INTO patients (name, age, hospital_id, admission_date, discharge_date) VALUES
('Rohan Mehta', 34, 1, '2025-09-01', '2025-09-05'),
('Ananya Sharma', 28, 2, '2025-09-02', NULL),
('Vikram Singh', 45, 3, '2025-09-03', '2025-09-08'),
('Neha Patel', 52, 4, '2025-09-04', NULL),
('Karan Gupta', 39, 5, '2025-09-05', '2025-09-07'),
('Pooja Nair', 31, 6, '2025-09-06', NULL),
('Amit Desai', 47, 7, '2025-09-07', '2025-09-12'),
('Sneha Iyer', 26, 8, '2025-09-08', NULL),
('Rahul Verma', 60, 9, '2025-09-09', '2025-09-15'),
('Divya Rao', 42, 10, '2025-09-10', NULL);



SELECT * FROM HOSPITALS;
SELECT * FROM PATIENTS;

INSERT INTO PATIENTS(NAME,AGE,HOSPITAL_ID,ADMISSION_DATE) VALUES('QWE',19,1,'2025-09-30');
    

