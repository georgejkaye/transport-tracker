DROP FUNCTION IF EXISTS select_bus_vehicle_user_details_count_by_user_id (
    INTEGER_NOTNULL
);
DROP FUNCTION IF EXISTS select_bus_vehicle_user_details_by_user_id_page (
    INTEGER_NOTNULL,
    TIMESTAMP WITH TIME ZONE,
    TIMESTAMP WITH TIME ZONE,
    INTEGER_NOTNULL,
    INTEGER_NOTNULL
);
DROP FUNCTION IF EXISTS select_bus_vehicle_user_details_count_by_user_id_and_vehicle_id (
    INTEGER_NOTNULL,
    INTEGER_NOTNULL
);
DROP FUNCTION IF EXISTS select_bus_vehicle_user_details_count_by_user_id_and_vehicle_id (
    INTEGER_NOTNULL,
    INTEGER_NOTNULL,
    TIMESTAMP WITH TIME ZONE,
    TIMESTAMP WITH TIME ZONE
);
DROP FUNCTION IF EXISTS select_bus_vehicle_user_details_by_user_id_and_vehicle_id_page (
    INTEGER_NOTNULL,
    INTEGER_NOTNULL,
    INTEGER_NOTNULL,
    INTEGER_NOTNULL
);
DROP FUNCTION IF EXISTS select_bus_vehicle_user_details_by_user_id_and_vehicle_id_page (
    INTEGER_NOTNULL,
    INTEGER_NOTNULL,
    TIMESTAMP WITH TIME ZONE,
    TIMESTAMP WITH TIME ZONE,
    INTEGER_NOTNULL,
    INTEGER_NOTNULL
);

CREATE OR REPLACE FUNCTION select_bus_vehicle_user_details_count_by_user_id (
    p_user_id INTEGER_NOTNULL,
    p_start_datetime TIMESTAMP WITH TIME ZONE,
    p_end_datetime TIMESTAMP WITH TIME ZONE
)
RETURNS SETOF count_result
LANGUAGE sql
AS
$$
SELECT COUNT(DISTINCT vehicle_id)
FROM transport_user_bus_vehicle_leg_summary_view
WHERE user_id = p_user_id
AND (p_start_datetime IS NULL OR board_datetime >= p_start_datetime)
AND (p_end_datetime IS NULL OR alight_datetime < p_end_datetime);
$$;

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
    operators,
    legs,
    duration
FROM transport_user_bus_vehicle_details_view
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
    operators,
    legs,
    duration
FROM transport_user_bus_vehicle_details_view
WHERE user_id = p_user_id
AND bus_vehicle_id = p_vehicle_id;
$$;

CREATE OR REPLACE FUNCTION select_bus_vehicle_user_details_by_user_id_page (
    p_user_id INTEGER_NOTNULL,
    p_start_datetime TIMESTAMP WITH TIME ZONE,
    p_end_datetime TIMESTAMP WITH TIME ZONE,
    p_first_row INTEGER_NOTNULL,
    p_rows_to_return INTEGER_NOTNULL
)
RETURNS SETOF bus_vehicle_user_summary
LANGUAGE sql
AS
$$
WITH filtered_vehicles AS (
    SELECT
        vehicle_id,
        COUNT(*) AS count,
        SUM(COALESCE(duration, INTERVAL '0 days')) AS duration
    FROM transport_user_bus_vehicle_leg_summary_view
    WHERE user_id = p_user_id
    AND (p_start_datetime IS NULL OR board_datetime >= p_start_datetime)
    AND (p_end_datetime IS NULL OR alight_datetime < p_end_datetime)
    GROUP BY vehicle_id
),
vehicle_operators AS (
    SELECT
        bus_vehicle_id AS vehicle_id,
        operators
    FROM transport_user_bus_vehicle_details_view
    WHERE user_id = p_user_id
)
SELECT
    bus_vehicle.bus_vehicle_id,
    bus_vehicle.vehicle_identifier,
    bus_vehicle.vehicle_name,
    bus_vehicle.numberplate,
    vehicle_operators.operators,
    filtered_vehicles.count,
    filtered_vehicles.duration
FROM filtered_vehicles
INNER JOIN bus_vehicle
ON filtered_vehicles.vehicle_id = bus_vehicle.bus_vehicle_id
INNER JOIN vehicle_operators
ON filtered_vehicles.vehicle_id = vehicle_operators.vehicle_id
ORDER BY filtered_vehicles.count DESC, bus_vehicle.bus_vehicle_id
OFFSET (p_first_row - 1)
LIMIT p_rows_to_return;
$$;

CREATE OR REPLACE FUNCTION select_bus_vehicle_user_details_count_by_user_id_and_vehicle_id (
    p_user_id INTEGER_NOTNULL,
    p_vehicle_id INTEGER_NOTNULL,
    p_start_datetime TIMESTAMP WITH TIME ZONE,
    p_end_datetime TIMESTAMP WITH TIME ZONE
)
RETURNS SETOF count_result
LANGUAGE sql
AS
$$
SELECT COUNT(*)
FROM transport_user_bus_vehicle_leg_summary_view
WHERE user_id = p_user_id
AND vehicle_id = p_vehicle_id
AND (p_start_datetime IS NULL OR board_datetime >= p_start_datetime)
AND (p_end_datetime IS NULL OR alight_datetime < p_end_datetime);
$$;

CREATE OR REPLACE FUNCTION select_bus_vehicle_user_details_by_user_id_and_vehicle_id_page (
    p_user_id INTEGER_NOTNULL,
    p_vehicle_id INTEGER_NOTNULL,
    p_start_datetime TIMESTAMP WITH TIME ZONE,
    p_end_datetime TIMESTAMP WITH TIME ZONE,
    p_first_row INTEGER_NOTNULL,
    p_rows_to_return INTEGER_NOTNULL
)
RETURNS SETOF bus_vehicle_user_details
LANGUAGE sql
AS
$$
SELECT
    vehicle.bus_vehicle_id,
    vehicle.identifier,
    vehicle.name,
    vehicle.numberplate,
    vehicle.operators,
    ARRAY(
        SELECT vehicle_leg
        FROM UNNEST(vehicle.legs) AS vehicle_leg
        INNER JOIN transport_user_bus_vehicle_leg_summary_view leg_summary
        ON leg_summary.user_id = vehicle.user_id
        AND leg_summary.vehicle_id = vehicle.bus_vehicle_id
        AND leg_summary.leg_id = (vehicle_leg).leg_id
        WHERE (p_start_datetime IS NULL OR leg_summary.board_datetime >= p_start_datetime)
        AND (p_end_datetime IS NULL OR leg_summary.alight_datetime < p_end_datetime)
        ORDER BY leg_summary.board_datetime, leg_summary.leg_id
        OFFSET (p_first_row - 1)
        LIMIT p_rows_to_return
    ),
    (
        SELECT SUM(COALESCE(leg_summary.duration, INTERVAL '0 days'))
        FROM transport_user_bus_vehicle_leg_summary_view leg_summary
        WHERE leg_summary.user_id = vehicle.user_id
        AND leg_summary.vehicle_id = vehicle.bus_vehicle_id
        AND (p_start_datetime IS NULL OR leg_summary.board_datetime >= p_start_datetime)
        AND (p_end_datetime IS NULL OR leg_summary.alight_datetime < p_end_datetime)
    )
FROM transport_user_bus_vehicle_details_view vehicle
WHERE vehicle.user_id = p_user_id
AND vehicle.bus_vehicle_id = p_vehicle_id
AND EXISTS (
    SELECT 1
    FROM transport_user_bus_vehicle_leg_summary_view leg_summary
    WHERE leg_summary.user_id = p_user_id
    AND leg_summary.vehicle_id = p_vehicle_id
    AND (p_start_datetime IS NULL OR leg_summary.board_datetime >= p_start_datetime)
    AND (p_end_datetime IS NULL OR leg_summary.alight_datetime < p_end_datetime)
);
$$;
