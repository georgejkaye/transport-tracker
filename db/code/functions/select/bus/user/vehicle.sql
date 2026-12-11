DROP FUNCTION IF EXISTS select_bus_vehicle_user_details_count_by_user_id (
    INTEGER_NOTNULL
);
DROP FUNCTION IF EXISTS select_bus_vehicle_user_details_by_user_id_page (
    INTEGER_NOTNULL,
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
SELECT COUNT(DISTINCT vehicle.bus_vehicle_id)
FROM transport_user_bus_vehicle_view vehicle
CROSS JOIN LATERAL UNNEST(vehicle.legs) AS vehicle_leg(leg)
WHERE vehicle.user_id = p_user_id
AND (
    p_start_datetime IS NULL
    OR COALESCE(
        ((vehicle_leg.leg).board_call).act_dep,
        ((vehicle_leg.leg).board_call).act_arr,
        ((vehicle_leg.leg).board_call).plan_dep,
        ((vehicle_leg.leg).board_call).plan_arr
    ) >= p_start_datetime
)
AND (
    p_end_datetime IS NULL
    OR COALESCE(
        ((vehicle_leg.leg).alight_call).act_arr,
        ((vehicle_leg.leg).alight_call).act_dep,
        ((vehicle_leg.leg).alight_call).plan_arr,
        ((vehicle_leg.leg).alight_call).plan_dep
    ) < p_end_datetime
);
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

CREATE OR REPLACE FUNCTION select_bus_vehicle_user_details_by_user_id_page (
    p_user_id INTEGER_NOTNULL,
    p_start_datetime TIMESTAMP WITH TIME ZONE,
    p_end_datetime TIMESTAMP WITH TIME ZONE,
    p_first_row INTEGER_NOTNULL,
    p_rows_to_return INTEGER_NOTNULL
)
RETURNS SETOF bus_vehicle_user_details
LANGUAGE sql
AS
$$
WITH filtered_vehicles AS (
    SELECT
        vehicle.bus_vehicle_id AS vehicle_id,
        vehicle.identifier,
        vehicle.name,
        vehicle.numberplate,
        vehicle.operator,
        ARRAY(
            SELECT vehicle_leg.leg
            FROM UNNEST(vehicle.legs) AS vehicle_leg(leg)
            WHERE (
                p_start_datetime IS NULL
                OR COALESCE(
                    ((vehicle_leg.leg).board_call).act_dep,
                    ((vehicle_leg.leg).board_call).act_arr,
                    ((vehicle_leg.leg).board_call).plan_dep,
                    ((vehicle_leg.leg).board_call).plan_arr
                ) >= p_start_datetime
            )
            AND (
                p_end_datetime IS NULL
                OR COALESCE(
                    ((vehicle_leg.leg).alight_call).act_arr,
                    ((vehicle_leg.leg).alight_call).act_dep,
                    ((vehicle_leg.leg).alight_call).plan_arr,
                    ((vehicle_leg.leg).alight_call).plan_dep
                ) < p_end_datetime
            )
            ORDER BY
                COALESCE(
                    ((vehicle_leg.leg).board_call).act_dep,
                    ((vehicle_leg.leg).board_call).act_arr,
                    ((vehicle_leg.leg).board_call).plan_dep,
                    ((vehicle_leg.leg).board_call).plan_arr
                ),
                (vehicle_leg.leg).leg_id
        ) AS legs
    FROM transport_user_bus_vehicle_view vehicle
    WHERE vehicle.user_id = p_user_id
)
SELECT *
FROM (
    SELECT
        vehicle_id,
        identifier,
        name,
        numberplate,
        operator,
        legs,
        (
            SELECT SUM((vehicle_leg.leg).duration)
            FROM UNNEST(filtered_vehicles.legs) AS vehicle_leg(leg)
        ) AS duration
    FROM filtered_vehicles
    WHERE CARDINALITY(legs) > 0
) filtered_vehicles
ORDER BY CARDINALITY(legs) DESC, vehicle_id
OFFSET (p_first_row - 1)
LIMIT p_rows_to_return;
$$;

CREATE OR REPLACE FUNCTION select_bus_vehicle_user_details_count_by_user_id_and_vehicle_id (
    p_user_id INTEGER_NOTNULL,
    p_vehicle_id INTEGER_NOTNULL
)
RETURNS SETOF count_result
LANGUAGE sql
AS
$$
SELECT COALESCE(CARDINALITY(vehicle.legs), 0)
FROM transport_user_bus_vehicle_view vehicle
WHERE vehicle.user_id = p_user_id
AND vehicle.bus_vehicle_id = p_vehicle_id;
$$;

CREATE OR REPLACE FUNCTION select_bus_vehicle_user_details_by_user_id_and_vehicle_id_page (
    p_user_id INTEGER_NOTNULL,
    p_vehicle_id INTEGER_NOTNULL,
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
    vehicle.operator,
    vehicle.legs[
        p_first_row:(p_first_row + p_rows_to_return - 1)
    ],
    vehicle.duration
FROM transport_user_bus_vehicle_view vehicle
WHERE vehicle.user_id = p_user_id
AND vehicle.bus_vehicle_id = p_vehicle_id;
$$;
