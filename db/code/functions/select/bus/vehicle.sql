CREATE OR REPLACE FUNCTION select_bus_vehicle_details (
    p_operator_id INTEGER,
    p_identifier TEXT_NOTNULL
) RETURNS SETOF bus_vehicle_details
LANGUAGE sql
AS
$$
SELECT
    bus_vehicle_details_view.bus_vehicle_id,
    bus_vehicle_details_view.operators,
    bus_vehicle_details_view.identifier,
    bus_vehicle_details_view.bustimes_id,
    bus_vehicle_details_view.numberplate,
    bus_vehicle_details_view.model,
    bus_vehicle_details_view.livery_style,
    bus_vehicle_details_view.name
FROM bus_vehicle_details_view
WHERE
    (p_operator_id IS NULL
    OR EXISTS (
        SELECT 1
        FROM UNNEST(bus_vehicle_details_view.operators) AS vehicle_operator
        WHERE (vehicle_operator).bus_operator_id = p_operator_id
    ))
AND
    (p_identifier IS NULL
    OR bus_vehicle_details_view.identifier = p_identifier);
$$;

CREATE OR REPLACE FUNCTION select_bus_vehicle_details_by_bus_vehicle_id (
    p_bus_vehicle_id INTEGER_NOTNULL
) RETURNS SETOF bus_vehicle_details
LANGUAGE sql
AS
$$
SELECT
    bus_vehicle_details_view.bus_vehicle_id,
    bus_vehicle_details_view.operators,
    bus_vehicle_details_view.identifier,
    bus_vehicle_details_view.bustimes_id,
    bus_vehicle_details_view.numberplate,
    bus_vehicle_details_view.model,
    bus_vehicle_details_view.livery_style,
    bus_vehicle_details_view.name
FROM bus_vehicle_details_view
WHERE bus_vehicle_details_view.bus_vehicle_id = p_bus_vehicle_id
$$;