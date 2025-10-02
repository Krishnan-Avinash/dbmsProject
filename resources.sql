USE CRM;

CREATE TABLE WARDS(
	WARD_ID INT AUTO_INCREMENT PRIMARY KEY,
    NAME VARCHAR(50),
    POPULATION INT
);

-- Disable foreign key checks
SET FOREIGN_KEY_CHECKS = 0;

-- Drop the table
DROP TABLE wards;

-- Re-enable foreign key checks
SET FOREIGN_KEY_CHECKS = 1;


CREATE TABLE RESOURCES(
	RESOURCE_ID INT AUTO_INCREMENT PRIMARY KEY,
    RESOURCE_TYPE ENUM('Water','Electricity','Waste'),
    TOTAL_SUPPLY INT,
    AVAILABLE_SUPPLY INT,
    WARD_ID INT,
    FOREIGN KEY(WARD_ID)
		REFERENCES WARDS(WARD_ID)
);

DROP TABLE RESOURCES;
DROP TABLE WARDS;

INSERT INTO WARDS (name, population) VALUES
('General Ward A', 45),
('General Ward B', 52),
('ICU A', 18),
('ICU B', 12),
('Emergency Ward A', 30),
('Emergency Ward B', 28),
('Maternity Ward A', 40),
('Maternity Ward B', 35),
('Pediatric Ward A', 32),
('Pediatric Ward B', 27),
('Oncology Ward A', 25),
('Oncology Ward B', 20),
('Burn Unit A', 15),
('Burn Unit B', 10),
('Surgical Ward A', 38),
('Surgical Ward B', 33),
('Isolation Ward A', 22),
('Isolation Ward B', 18),
('Cardiology Ward A', 29),
('Cardiology Ward B', 26),
('Neurology Ward A', 24),
('Neurology Ward B', 21),
('Dialysis Ward A', 16),
('Dialysis Ward B', 14),
('Orthopedic Ward A', 31),
('Orthopedic Ward B', 28),
('Psychiatric Ward A', 20),
('Psychiatric Ward B', 17),
('VIP Ward A', 7),
('VIP Ward B', 5),
('Rehab Ward', 19),
('Infectious Diseases Ward', 23),
('Geriatric Ward', 26),
('High Dependency Unit', 12),
('Observation Ward', 34),
('Post-Operative Ward', 29),
('Trauma Ward', 27),
('Neonatal ICU', 14),
('Palliative Care Ward', 18);

SELECT * FROM WARDS;

INSERT INTO RESOURCES (resource_type, total_supply, available_supply, ward_id) VALUES
-- General Ward A
('Water', 5000, 4200, 1),
('Electricity', 3000, 2800, 1),
('Waste', 800, 600, 1),

-- General Ward B
('Water', 5200, 5000, 2),
('Electricity', 3200, 3100, 2),
('Waste', 750, 700, 2),

-- ICU A
('Water', 2500, 2000, 3),
('Electricity', 4000, 3900, 3),
('Waste', 500, 300, 3),

-- ICU B
('Water', 2200, 1900, 4),
('Electricity', 3800, 3700, 4),
('Waste', 450, 320, 4),

-- Emergency Ward A
('Water', 4000, 3500, 5),
('Electricity', 3500, 3400, 5),
('Waste', 700, 500, 5),

-- Emergency Ward B
('Water', 3800, 3600, 6),
('Electricity', 3300, 3100, 6),
('Waste', 650, 600, 6),

-- Maternity Ward A
('Water', 4200, 3900, 7),
('Electricity', 3100, 2950, 7),
('Waste', 600, 550, 7),

-- Maternity Ward B
('Water', 4100, 3700, 8),
('Electricity', 3000, 2800, 8),
('Waste', 580, 520, 8),

-- Pediatric Ward A
('Water', 3900, 3500, 9),
('Electricity', 2800, 2600, 9),
('Waste', 550, 500, 9),

-- Pediatric Ward B
('Water', 3700, 3300, 10),
('Electricity', 2700, 2500, 10),
('Waste', 520, 480, 10),

-- Oncology Ward A
('Water', 3600, 3400, 11),
('Electricity', 2900, 2800, 11),
('Waste', 530, 500, 11),

-- Oncology Ward B
('Water', 3500, 3100, 12),
('Electricity', 2700, 2600, 12),
('Waste', 500, 470, 12),

-- Burn Unit A
('Water', 2800, 2500, 13),
('Electricity', 3000, 2850, 13),
('Waste', 450, 400, 13),

-- Burn Unit B
('Water', 2600, 2300, 14),
('Electricity', 2800, 2700, 14),
('Waste', 420, 380, 14),

-- Surgical Ward A
('Water', 4300, 4000, 15),
('Electricity', 3500, 3400, 15),
('Waste', 700, 650, 15);


-- Surgical Ward B
INSERT INTO resources (resource_type, total_supply, available_supply, ward_id) VALUES
('Water', 4200, 3800, 16),
('Electricity', 3400, 3300, 16),
('Waste', 680, 640, 16),

-- Isolation Ward A
('Water', 3100, 2900, 17),
('Electricity', 2600, 2450, 17),
('Waste', 500, 470, 17),

-- Isolation Ward B
('Water', 3000, 2700, 18),
('Electricity', 2500, 2350, 18),
('Waste', 480, 450, 18),

-- Cardiology Ward A
('Water', 3700, 3500, 19),
('Electricity', 3100, 2950, 19),
('Waste', 600, 560, 19),

-- Cardiology Ward B
('Water', 3600, 3300, 20),
('Electricity', 3000, 2850, 20),
('Waste', 580, 540, 20),

-- Neurology Ward A
('Water', 3400, 3100, 21),
('Electricity', 2800, 2600, 21),
('Waste', 550, 510, 21),

-- Neurology Ward B
('Water', 3300, 3000, 22),
('Electricity', 2700, 2550, 22),
('Waste', 530, 500, 22),

-- Dialysis Ward A
('Water', 2500, 2200, 23),
('Electricity', 2400, 2250, 23),
('Waste', 400, 370, 23),

-- Dialysis Ward B
('Water', 2400, 2100, 24),
('Electricity', 2300, 2200, 24),
('Waste', 380, 360, 24),

-- Orthopedic Ward A
('Water', 4100, 3900, 25),
('Electricity', 3300, 3150, 25),
('Waste', 670, 640, 25),

-- Orthopedic Ward B
('Water', 4000, 3700, 26),
('Electricity', 3200, 3050, 26),
('Waste', 650, 620, 26),

-- Psychiatric Ward A
('Water', 2900, 2600, 27),
('Electricity', 2500, 2400, 27),
('Waste', 480, 450, 27),

-- Psychiatric Ward B
('Water', 2800, 2500, 28),
('Electricity', 2400, 2300, 28),
('Waste', 460, 430, 28),

-- VIP Ward A
('Water', 2000, 1900, 29),
('Electricity', 2200, 2150, 29),
('Waste', 300, 280, 29),

-- VIP Ward B
('Water', 1800, 1700, 30),
('Electricity', 2000, 1950, 30),
('Waste', 280, 260, 30),

-- Rehab Ward
('Water', 3100, 2800, 31),
('Electricity', 2700, 2500, 31),
('Waste', 520, 490, 31),

-- Infectious Diseases Ward
('Water', 3200, 2900, 32),
('Electricity', 2800, 2600, 32),
('Waste', 540, 510, 32),

-- Geriatric Ward
('Water', 3500, 3300, 33),
('Electricity', 2900, 2700, 33),
('Waste', 560, 530, 33),

-- High Dependency Unit
('Water', 2600, 2400, 34),
('Electricity', 3100, 3000, 34),
('Waste', 420, 390, 34),

-- Observation Ward
('Water', 3900, 3700, 35),
('Electricity', 3300, 3150, 35),
('Waste', 640, 600, 35),

-- Post-Operative Ward
('Water', 3800, 3600, 36),
('Electricity', 3200, 3050, 36),
('Waste', 620, 580, 36),

-- Trauma Ward
('Water', 3700, 3400, 37),
('Electricity', 3100, 2950, 37),
('Waste', 600, 560, 37),

-- Neonatal ICU
('Water', 2400, 2200, 38),
('Electricity', 2600, 2500, 38),
('Waste', 350, 330, 38),

-- Palliative Care Ward
('Water', 3000, 2700, 39),
('Electricity', 2800, 2650, 39),
('Waste', 500, 470, 39);


INSERT INTO wards (name, population) VALUES
('Central Ward', 25000),
('North Ward', 18000),
('South Ward', 22000),
('East Ward', 15000),
('West Ward', 20000);



INSERT INTO resources (resource_type, total_supply, available_supply, ward_id) VALUES
('Water', 10000, 1500, 1),   -- 15% available (should show up)
('Electricity', 5000, 4500, 1),  -- 90% available
('Waste', 2000, 300, 1),     -- 15% available (should show up)

('Water', 8000, 6000, 2),    -- 75% available
('Electricity', 4000, 700, 2),   -- 17.5% available (should show up)
('Waste', 1500, 1400, 2),    -- 93% available

('Water', 9000, 2000, 3),    -- 22% available (close, but not <20)
('Electricity', 4500, 600, 3),   -- 13% available (should show up)
('Waste', 1800, 1700, 3),    -- 94% available

('Water', 7000, 6900, 4),    -- 98% available
('Electricity', 3500, 3000, 4),  -- 85% available
('Waste', 1600, 100, 4),     -- 6% available (should show up)

('Water', 9500, 9200, 5),    -- 96% available
('Electricity', 4200, 4000, 5),  -- 95% available
('Waste', 1750, 1700, 5);    -- 97% available
