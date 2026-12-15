DROP VIEW IF EXISTS bus_vehicle_details_view;

CREATE OR REPLACE VIEW bus_vehicle_details_view AS
SELECT
    bus_vehicle.bus_vehicle_id,
    ARRAY(
        SELECT (
            bus_operator.bus_operator_id,
            bus_operator.operator_name,
            bus_operator.national_operator_code,
            bus_vehicle_operator.dates
        )::bus_vehicle_operator_summary
        FROM bus_vehicle_operator
        INNER JOIN bus_operator
        ON bus_vehicle_operator.bus_operator_id = bus_operator.bus_operator_id
        WHERE bus_vehicle_operator.bus_vehicle_id = bus_vehicle.bus_vehicle_id
        ORDER BY lower(bus_vehicle_operator.dates), bus_operator.bus_operator_id
    ) AS operators,
    bus_vehicle.vehicle_identifier AS identifier,
    bus_vehicle.bustimes_id,
    bus_vehicle.numberplate,
    bus_model.bus_model_name AS model,
    bus_vehicle.livery_style,
    bus_vehicle.vehicle_name AS name
FROM bus_vehicle
INNER JOIN bus_model
ON bus_model.bus_model_id = bus_vehicle.bus_model_id;
