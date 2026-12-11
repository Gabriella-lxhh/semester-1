-- Update anomaly
UPDATE driver_rota
SET mgr_phone = '0113 496 0199'
WHERE driver_id = 3
  AND shift_date = '2026-12-01';

SELECT driver_name, shift_date, mgr_phone
FROM driver_rota
WHERE zone_manager = 'Dan Okafor';

-- Insert anomaly
INSERT INTO driver_rota (driver_id, driver_name)
VALUES (99, 'Leo Grant');

-- Delete anomaly
SELECT driver_name, shift_date, vehicle_reg, vehicle_type
FROM driver_rota
WHERE driver_id = 7;

DELETE FROM driver_rota
WHERE driver_id = 7 AND shift_date = '2026-12-02';

SELECT driver_name, shift_date, vehicle_reg, vehicle_type
FROM driver_rota
WHERE driver_id = 7;

-- INSERT INTO driver_rota (driver_id, driver_name)
-- VALUES (99, 'Leo Grant');