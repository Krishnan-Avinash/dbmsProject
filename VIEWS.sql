USE CRM;

CREATE VIEW view_resource_shortages AS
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


SELECT * FROM VIEW_RESOURCE_SHORTAGES;

CREATE VIEW view_hospital_utilization AS
SELECT 
    h.hospital_id,
    h.name AS hospital_name,
    w.name AS ward_name,
    h.capacity,
    h.occupied_beds,
    ROUND((h.occupied_beds / h.capacity) * 100, 2) AS utilization_percent
FROM hospitals h
JOIN wards w ON h.ward_id = w.ward_id;

SELECT * FROM view_hospital_utilization ORDER BY utilization_percent DESC;

CREATE VIEW view_transport_delays AS
SELECT 
    b.bus_id,
    b.route_no,
    b.driver_name,
    bs.departure_time,
    bs.arrival_time,
    bs.status
FROM buses b
JOIN bus_schedule bs ON b.bus_id = bs.bus_id
WHERE bs.status = 'Delayed';

SELECT * FROM view_transport_delays;

CREATE VIEW view_complaint_resolution AS
SELECT 
    c.complaint_id,
    ct.name AS citizen_name,
    o.name AS officer_name,
    c.description,
    c.status,
    c.created_at,
    c.resolved_at
FROM complaints c
JOIN citizens ct ON c.citizen_id = ct.citizen_id
LEFT JOIN officers o ON c.officer_id = o.officer_id;

SELECT * FROM view_complaint_resolution WHERE status != 'Resolved';
