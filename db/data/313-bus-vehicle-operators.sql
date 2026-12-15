CREATE TABLE IF NOT EXISTS bus_vehicle_operator (
    bus_vehicle_operator_id SERIAL PRIMARY KEY,
    bus_vehicle_id INT NOT NULL,
    bus_operator_id INT NOT NULL,
    dates DATERANGE NOT NULL,
    FOREIGN KEY (bus_vehicle_id) REFERENCES bus_vehicle(bus_vehicle_id),
    FOREIGN KEY (bus_operator_id) REFERENCES bus_operator(bus_operator_id),
    CONSTRAINT no_overlapping_bus_vehicle_operators
    EXCLUDE USING gist (
        bus_operator_id WITH =,
        bus_vehicle_id WITH =,
        dates WITH &&
    )
);

INSERT INTO bus_vehicle_operator (
    bus_vehicle_id,
    bus_operator_id,
    dates
)
SELECT
    bus_vehicle.bus_vehicle_id,
    bus_vehicle.bus_operator_id,
    '[2020-01-01,)'
FROM bus_vehicle
WHERE NOT EXISTS (
    SELECT 1
    FROM bus_vehicle_operator
    WHERE bus_vehicle_operator.bus_vehicle_id = bus_vehicle.bus_vehicle_id
    AND bus_vehicle_operator.bus_operator_id = bus_vehicle.bus_operator_id
);

UPDATE bus_vehicle_operator
SET dates = '[2020-01-01,2026-11-01)'
WHERE bus_operator_id IN (2095, 2142)
AND dates <> '[2020-01-01,2026-11-01)'::daterange;

INSERT INTO bus_vehicle_operator (
    bus_vehicle_id,
    bus_operator_id,
    dates
)
SELECT
    bus_vehicle.bus_vehicle_id,
    2862,
    '[2026-11-01,)'
FROM bus_vehicle
WHERE bus_operator_id IN (2095, 2142)
AND NOT EXISTS (
    SELECT 1
    FROM bus_vehicle_operator
    WHERE bus_vehicle_operator.bus_vehicle_id = bus_vehicle.bus_vehicle_id
    AND bus_vehicle_operator.bus_operator_id = 2862
);

UPDATE bus_journey
SET bus_vehicle_id = nxwm_vehicle.bus_vehicle_id
FROM bus_vehicle wmb_vehicle
INNER JOIN bus_vehicle nxwm_vehicle
ON nxwm_vehicle.bus_operator_id = 2142
AND wmb_vehicle.bus_operator_id = 2862
AND nxwm_vehicle.vehicle_identifier = wmb_vehicle.vehicle_identifier
WHERE bus_journey.bus_vehicle_id = wmb_vehicle.bus_vehicle_id;

DELETE FROM bus_vehicle_operator
WHERE bus_vehicle_id IN (
    SELECT bus_vehicle_id
    FROM bus_vehicle
    WHERE bus_operator_id = 2862
);

DELETE FROM bus_vehicle
WHERE bus_operator_id = 2862;

ALTER TABLE bus_vehicle
DROP COLUMN IF EXISTS bus_operator;