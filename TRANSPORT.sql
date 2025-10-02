SHOW DATABASES;
USE CRM;

CREATE TABLE buses (
    bus_id INT AUTO_INCREMENT PRIMARY KEY,
    route_no VARCHAR(20),
    driver_name VARCHAR(100),
    capacity INT
);


ALTER TABLE BUSES AUTO_INCREMENT = 1;

CREATE TABLE bus_schedule (
    schedule_id INT AUTO_INCREMENT PRIMARY KEY,
    bus_id INT,
    departure_time DATETIME,
    arrival_time DATETIME,
    status ENUM('On Time','Delayed'),
    FOREIGN KEY (bus_id) REFERENCES buses(bus_id)
);


ALTER TABLE BUS_SCHEDULE AUTO_INCREMENT = 1;

INSERT INTO buses (route_no, driver_name, capacity) VALUES
('101A', 'Rajesh Kumar', 50),
('102B', 'Anil Sharma', 45),
('103C', 'Suresh Gupta', 60),
('104D', 'Vikram Yadav', 55),
('105E', 'Arjun Mehta', 40),
('106F', 'Ravi Patel', 65),
('107G', 'Manoj Verma', 50),
('108H', 'Deepak Nair', 70),
('109I', 'Kiran Reddy', 55),
('110J', 'Amit Joshi', 60);

SELECT * FROM BUSES;

INSERT INTO bus_schedule (bus_id, departure_time, arrival_time, status) VALUES
(1, '2025-09-14 07:00:00', '2025-09-14 08:15:00', 'On Time'),
(2, '2025-09-14 07:30:00', '2025-09-14 08:45:00', 'Delayed'),
(3, '2025-09-14 08:00:00', '2025-09-14 09:20:00', 'On Time'),
(4, '2025-09-14 08:15:00', '2025-09-14 09:40:00', 'On Time'),
(5, '2025-09-14 08:45:00', '2025-09-14 10:00:00', 'Delayed'),
(6, '2025-09-14 09:00:00', '2025-09-14 10:10:00', 'On Time'),
(7, '2025-09-14 09:15:00', '2025-09-14 10:25:00', 'Delayed'),
(8, '2025-09-14 09:30:00', '2025-09-14 10:50:00', 'On Time'),
(9, '2025-09-14 10:00:00', '2025-09-14 11:20:00', 'On Time'),
(10, '2025-09-14 10:30:00', '2025-09-14 11:45:00', 'Delayed');

SELECT * FROM BUS_SCHEDULE;