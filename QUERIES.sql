USE CRM;

SELECT * FROM RESOURCES;

SELECT 
    w.ward_id,
    w.name AS ward_name,
    r.resource_type,
    r.total_supply,
    r.available_supply,
    ROUND((r.available_supply / r.total_supply) * 100, 2) AS availability_percent
FROM wards w
JOIN resources r ON w.ward_id = r.ward_id
WHERE (r.available_supply / r.total_supply) < 0.2;

-- MAX OCCUPIED HOSPITAL-- 

SELECT * FROM HOSPITALS;
SELECT NAME AS HOSPITAL_NAME,CAPACITY,OCCUPIED_BEDS,ROUND((occupied_beds / capacity) * 100, 2) AS OCCUPANCY_PERCENT FROM HOSPITALS ORDER BY(OCCUPANCY_PERCENT) DESC LIMIT 1;

-- BUS DELAYED --
SELECT * FROM BUSES;
SELECT * FROM BUS_SCHEDULE;

SELECT B.BUS_ID AS ID,
B.ROUTE_NO AS ROUTE_NO,
B.DRIVER_NAME AS DRIVER_NAME,
BS.STATUS AS STATUS 
FROM BUSES AS B
INNER JOIN BUS_SCHEDULE AS BS 
ON B.BUS_ID=BS.BUS_ID 
WHERE BS.STATUS='DELAYED';


-- COMPLAINTS --
SELECT * FROM COMPLAINTS;


SELECT * FROM HOSPITALS;
SELECT * FROM PATIENTS;
INSERT INTO patients (name, age, hospital_id, admission_date, discharge_date) VALUES
('TEMP',99,1,'2025-09-01', '2025-09-05');