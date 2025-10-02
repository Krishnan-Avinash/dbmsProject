USE CRM;

CREATE TRIGGER after_patient_admit
AFTER INSERT ON patients
FOR EACH ROW
    UPDATE hospitals
    SET occupied_beds = occupied_beds + 1
    WHERE hospital_id = NEW.hospital_id;
    
CREATE TRIGGER after_patient_discharge
AFTER UPDATE ON patients
FOR EACH ROW
UPDATE hospitals
SET occupied_beds = occupied_beds - 1
WHERE hospital_id = NEW.hospital_id
  AND NEW.discharge_date IS NOT NULL
  AND OLD.discharge_date IS NULL;

-- MARK BUS AR RUNNING WHEN NEW IS ADDED --
CREATE TRIGGER after_schedule_insert
AFTER INSERT ON BUS_schedule
FOR EACH ROW
    UPDATE buses
    SET status = 'Running'
    WHERE bus_id = NEW.bus_id;
    
-- When schedule is completed → mark bus as Available --
CREATE TRIGGER after_schedule_update
AFTER UPDATE ON BUS_schedule
FOR EACH ROW
UPDATE buses
SET status = 'Available'
WHERE bus_id = NEW.bus_id
  AND NEW.status = 'Completed';


-- WHEN RESOURCE ASSIGNED DECREASE AVAILABLE COUNT --
CREATE TRIGGER after_resource_insert
AFTER INSERT ON resources
FOR EACH ROW
    UPDATE resources
    SET available_supply = available_supply - 1
    WHERE resource_id = NEW.resource_id;
    
CREATE TRIGGER after_resource_release
AFTER DELETE ON resources
FOR EACH ROW
    UPDATE resources
    SET available_quantity = available_quantity + 1
    WHERE resource_id = OLD.resource_id;
    
    DROP TRIGGER IF EXISTS after_resource_insertX;

SHOW TABLES;

SHOW TABLES;
SELECT * FROM PATIENTS;

DESC PATIENTS;

DROP TABLE WARDS;
