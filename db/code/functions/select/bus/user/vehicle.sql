CREATE OR REPLACE FUNCTION select_bus_vehicle_user_details_by_user_id (
    p_user_id INTEGER_NOTNULL
) RETURNS SETOF bus_vehicle_user_details
LANGUAGE sql
AS
$$
SELECT
    bus_vehicle_id,
    identifier,
    name,
    numberplate,
    operator,
    legs,
    duration
FROM transport_user_bus_vehicle_view
WHERE user_id = p_user_id
ORDER BY CARDINALITY(legs) DESC;
$$;

CREATE OR REPLACE FUNCTION select_bus_vehicle_user_details_by_user_id_and_vehicle_id (
    p_user_id INTEGER_NOTNULL,
    p_vehicle_id INTEGER_NOTNULL
) RETURNS SETOF bus_vehicle_user_details
LANGUAGE sql
AS
$$
SELECT
    bus_vehicle_id,
    identifier,
    name,
    numberplate,
    operator,
    legs,
    duration
FROM transport_user_bus_vehicle_view
WHERE user_id = p_user_id
AND bus_vehicle_id = p_vehicle_id;
$$;