USE CRM;

CREATE TABLE citizens (
    citizen_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    address VARCHAR(200),
    ward_id INT,
    FOREIGN KEY (ward_id) REFERENCES wards(ward_id)
);

-- Disable foreign key checks
SET FOREIGN_KEY_CHECKS = 0;

-- Drop the table
DROP TABLE COMPLAINTS;

-- Re-enable foreign key checks
SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE officers (
    officer_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    department VARCHAR(100),
    ward_id INT,
    FOREIGN KEY (ward_id) REFERENCES wards(ward_id)
);

CREATE TABLE complaints (
    complaint_id INT AUTO_INCREMENT PRIMARY KEY,
    citizen_id INT,
    description TEXT,
    status ENUM('Open','In Progress','Resolved') DEFAULT 'Open',
    officer_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    resolved_at TIMESTAMP NULL,
    FOREIGN KEY (citizen_id) REFERENCES citizens(citizen_id),
    FOREIGN KEY (officer_id) REFERENCES officers(officer_id)
);


ALTER TABLE CITIZENS AUTO_INCREMENT = 1;

ALTER TABLE OFFICERS AUTO_INCREMENT = 1;

ALTER TABLE COMPLAINTS AUTO_INCREMENT = 1;

INSERT INTO citizens (name, address, ward_id) VALUES
('Ramesh Kumar', '12 MG Road, Ward 1', 1),
('Priya Sharma', '45 Green Park, Ward 2', 2),
('Amit Verma', '78 Lake View, Ward 3', 3),
('Neha Gupta', '33 Hilltop Colony, Ward 4', 4),
('Arjun Nair', '21 Sunrise Apartments, Ward 5', 5),
('Kavita Iyer', '56 Riverbend Street, Ward 6', 6),
('Manish Reddy', '14 Metro Lane, Ward 7', 7),
('Sneha Desai', '90 Downtown Plaza, Ward 8', 8),
('Rohit Mehta', '23 Westend Block, Ward 9', 9),
('Ananya Joshi', '67 Eastside Towers, Ward 10', 10),
('Suresh Patel', '8 Gandhi Nagar, Ward 1', 1),
('Pooja Singh', '19 Shanti Colony, Ward 2', 2),
('Deepak Rao', '44 Rosewood Lane, Ward 3', 3),
('Divya Menon', '31 Lotus Enclave, Ward 4', 4),
('Karan Malhotra', '77 Maple Residency, Ward 5', 5);


SELECT * FROM CITIZENS;

INSERT INTO officers (name, department, ward_id) VALUES
('Ashok Kumar', 'Water Supply', 1),
('Meena Sharma', 'Electricity', 2),
('Vikram Gupta', 'Waste Management', 3),
('Rajesh Nair', 'Healthcare', 4),
('Anita Patel', 'Transportation', 5),
('Sanjay Verma', 'Water Supply', 6),
('Kavita Desai', 'Electricity', 7),
('Manoj Reddy', 'Waste Management', 8),
('Sunita Iyer', 'Healthcare', 9),
('Arun Joshi', 'Transportation', 10),
('Deepak Mehta', 'Water Supply', 1),
('Rohini Rao', 'Electricity', 2),
('Karan Malhotra', 'Waste Management', 3),
('Pooja Menon', 'Healthcare', 4),
('Ravi Singh', 'Transportation', 5);

SELECT * FROM OFFICERS;

INSERT INTO complaints (citizen_id, description, status, officer_id, created_at, resolved_at) VALUES
(1, 'Street lights not working in ward.', 'Open', 3, '2025-09-01 10:15:00', NULL),
(2, 'Garbage collection not done properly.', 'In Progress', 5, '2025-09-02 12:30:00', NULL),
(3, 'Water leakage in main pipeline.', 'Resolved', 2, '2025-08-28 09:00:00', '2025-09-03 14:45:00'),
(4, 'Noise complaint from nearby factory.', 'Open', 7, '2025-09-05 16:20:00', NULL),
(5, 'Potholes on the main road.', 'In Progress', 4, '2025-09-03 11:10:00', NULL),
(6, 'Illegal parking issue.', 'Resolved', 6, '2025-08-30 15:40:00', '2025-09-02 10:25:00'),
(7, 'Street cleaning not done.', 'Open', 8, '2025-09-06 09:50:00', NULL),
(8, 'Public park maintenance required.', 'In Progress', 1, '2025-09-04 14:05:00', NULL),
(9, 'Complaint about stray animals.', 'Resolved', 9, '2025-08-29 10:30:00', '2025-09-01 12:00:00'),
(10, 'Traffic signal malfunctioning.', 'Open', 11, '2025-09-07 17:15:00', NULL),
(11, 'Complaint about unclean water.', 'In Progress', 10, '2025-09-01 08:20:00', NULL),
(12, 'Broken footpath in ward.', 'Resolved', 12, '2025-08-27 13:50:00', '2025-09-04 09:10:00'),
(13, 'Unauthorized construction.', 'Open', 13, '2025-09-05 10:45:00', NULL),
(14, 'Street vandalism reported.', 'In Progress', 14, '2025-09-03 16:00:00', NULL),
(15, 'Public lighting issue in park.', 'Resolved', 15, '2025-08-31 11:25:00', '2025-09-05 15:30:00'),
(1, 'Overflowing sewage problem.', 'Open', 2, '2025-09-06 09:35:00', NULL),
(2, 'Complaint about school building.', 'In Progress', 3, '2025-09-02 14:50:00', NULL),
(3, 'Complaint on traffic congestion.', 'Resolved', 4, '2025-08-28 08:15:00', '2025-09-03 13:20:00'),
(4, 'Illegal dumping in lake area.', 'Open', 5, '2025-09-07 11:10:00', NULL),
(5, 'Missing manhole cover.', 'In Progress', 6, '2025-09-01 15:30:00', NULL);

