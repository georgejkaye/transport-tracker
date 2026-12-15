DROP VIEW IF EXISTS bus_leg_summary_view CASCADE;
DROP VIEW IF EXISTS bus_leg_journey_summary_view CASCADE;

CREATE VIEW bus_leg_summary_view AS
WITH bus_leg_board AS (
    SELECT DISTINCT ON (bus_leg_journey.bus_leg_id)
        bus_leg_journey.bus_leg_id,
        board_stop.bus_stop_id,
        board_stop.atco_code,
        board_stop.locality_name,
        board_stop.stop_name,
        board_stop.street_name,
        board_stop.indicator,
        board_call.plan_dep,
        board_call.act_dep,
        board_call.plan_arr,
        board_call.act_arr
    FROM bus_leg_journey
    INNER JOIN bus_call board_call
    ON bus_leg_journey.board_call_id = board_call.bus_call_id
    INNER JOIN bus_stop board_stop
    ON board_call.bus_stop_id = board_stop.bus_stop_id
    ORDER BY
        bus_leg_journey.bus_leg_id,
        COALESCE(
            board_call.plan_dep,
            board_call.plan_arr
        ) ASC NULLS LAST,
        board_call.bus_call_id ASC
)
SELECT
    bus_leg.bus_leg_id,
    (
        bus_leg_operator.bus_operator_id,
        bus_leg_operator.name,
        bus_leg_operator.national_operator_code
    )::bus_operator_summary AS operator,
    bus_leg_service.services,
    CASE
        WHEN bus_leg_vehicle.bus_vehicle_id IS NULL THEN NULL
        ELSE (
            bus_leg_vehicle.bus_vehicle_id,
            bus_leg_vehicle.operator,
            bus_leg_vehicle.vehicle_identifier,
            bus_leg_vehicle.numberplate,
            bus_leg_vehicle.name
        )::bus_leg_vehicle_summary
    END AS vehicle,
    (
        bus_leg_board.bus_stop_id,
        bus_leg_board.atco_code,
        bus_leg_board.stop_name,
        bus_leg_board.locality_name,
        bus_leg_board.indicator,
        COALESCE(bus_leg_board.plan_dep, bus_leg_board.plan_arr),
        COALESCE(bus_leg_board.act_dep, bus_leg_board.act_arr)
    )::bus_leg_summary_board_stop AS board_stop,
    (
        bus_leg_alight.bus_stop_id,
        bus_leg_alight.atco_code,
        bus_leg_alight.stop_name,
        bus_leg_alight.locality_name,
        bus_leg_alight.indicator,
        COALESCE(bus_leg_alight.plan_dep, bus_leg_alight.plan_arr),
        COALESCE(bus_leg_alight.act_dep, bus_leg_alight.act_arr)
    )::bus_leg_summary_alight_stop AS alight_stop,
    CASE
        WHEN COALESCE(
            bus_leg_alight.act_arr,
            bus_leg_alight.act_dep,
            bus_leg_alight.plan_arr,
            bus_leg_alight.plan_dep
        ) >= COALESCE(
            bus_leg_board.act_dep,
            bus_leg_board.act_arr,
            bus_leg_board.plan_dep,
            bus_leg_board.plan_arr
        )
        THEN COALESCE(
            bus_leg_alight.act_arr,
            bus_leg_alight.act_dep,
            bus_leg_alight.plan_arr,
            bus_leg_alight.plan_dep
        ) - COALESCE(
            bus_leg_board.act_dep,
            bus_leg_board.act_arr,
            bus_leg_board.plan_dep,
            bus_leg_board.plan_arr
        )
        ELSE NULL
    END AS duration
FROM bus_leg
INNER JOIN (
    SELECT
        bus_leg.bus_leg_id,
        ARRAY_AGG(
            DISTINCT
            (
                bus_service.bus_service_id,
                (
                    bus_operator.bus_operator_id,
                    bus_operator.operator_name,
                    bus_operator.national_operator_code
                )::bus_operator_summary,
                bus_service.service_line
            )::bus_service_summary
        ) AS services
    FROM bus_leg
    INNER JOIN bus_leg_journey
    ON bus_leg.bus_leg_id = bus_leg_journey.bus_leg_id
    INNER JOIN bus_journey
    ON bus_leg_journey.bus_journey_id = bus_journey.bus_journey_id
    INNER JOIN bus_service
    ON bus_journey.bus_service_id = bus_service.bus_service_id
    INNER JOIN bus_operator
    ON bus_service.bus_operator_id = bus_operator.bus_operator_id
    GROUP BY bus_leg.bus_leg_id
) bus_leg_service
ON bus_leg.bus_leg_id = bus_leg_service.bus_leg_id
INNER JOIN bus_leg_board
ON bus_leg.bus_leg_id = bus_leg_board.bus_leg_id
INNER JOIN (
    SELECT DISTINCT ON (bus_leg_journey.bus_leg_id)
        bus_leg_journey.bus_leg_id,
        alight_stop.bus_stop_id,
        alight_stop.atco_code,
        alight_stop.locality_name,
        alight_stop.stop_name,
        alight_stop.street_name,
        alight_stop.indicator,
        alight_call.plan_dep,
        alight_call.act_dep,
        alight_call.plan_arr,
        alight_call.act_arr
    FROM bus_leg_journey
    INNER JOIN bus_call alight_call
    ON bus_leg_journey.alight_call_id = alight_call.bus_call_id
    INNER JOIN bus_stop alight_stop
    ON alight_call.bus_stop_id = alight_stop.bus_stop_id
    ORDER BY
        bus_leg_journey.bus_leg_id,
        COALESCE(
            alight_call.plan_arr,
            alight_call.plan_dep
        ) DESC NULLS LAST,
        alight_call.bus_call_id DESC
) bus_leg_alight
ON bus_leg.bus_leg_id = bus_leg_alight.bus_leg_id
INNER JOIN (
    SELECT DISTINCT
        bus_leg.bus_leg_id,
        bus_operator.bus_operator_id,
        bus_operator.operator_name AS name,
        bus_operator.national_operator_code
    FROM bus_leg
    INNER JOIN bus_leg_journey
    ON bus_leg.bus_leg_id = bus_leg_journey.bus_leg_id
    INNER JOIN bus_journey
    ON bus_leg_journey.bus_journey_id = bus_journey.bus_journey_id
    INNER JOIN bus_service
    ON bus_journey.bus_service_id = bus_service.bus_service_id
    INNER JOIN bus_operator
    ON bus_service.bus_operator_id = bus_operator.bus_operator_id
) bus_leg_operator
ON bus_leg.bus_leg_id = bus_leg_operator.bus_leg_id
LEFT JOIN (
    SELECT DISTINCT
        bus_leg.bus_leg_id,
        (
            SELECT (
                bus_operator.bus_operator_id,
                bus_operator.operator_name,
                bus_operator.national_operator_code
            )::bus_operator_summary
            FROM bus_vehicle_operator
            INNER JOIN bus_operator
            ON bus_vehicle_operator.bus_operator_id = bus_operator.bus_operator_id
            WHERE bus_vehicle_operator.bus_vehicle_id = bus_vehicle.bus_vehicle_id
            AND bus_vehicle_operator.dates @> COALESCE(
                bus_leg_board.act_dep,
                bus_leg_board.act_arr,
                bus_leg_board.plan_dep,
                bus_leg_board.plan_arr
            )::date
        ) AS operator,
        bus_vehicle.bus_vehicle_id,
        bus_vehicle.vehicle_identifier,
        bus_vehicle.numberplate,
        bus_vehicle.vehicle_name AS name
    FROM bus_leg
    INNER JOIN bus_leg_board
    ON bus_leg.bus_leg_id = bus_leg_board.bus_leg_id
    INNER JOIN bus_leg_journey
    ON bus_leg.bus_leg_id = bus_leg_journey.bus_leg_id
    INNER JOIN bus_journey
    ON bus_leg_journey.bus_journey_id = bus_journey.bus_journey_id
    INNER JOIN bus_vehicle
    ON bus_journey.bus_vehicle_id = bus_vehicle.bus_vehicle_id
) bus_leg_vehicle
ON bus_leg.bus_leg_id = bus_leg_vehicle.bus_leg_id;

CREATE VIEW bus_leg_journey_summary_view AS
WITH journey_start AS (
    SELECT DISTINCT ON (bus_call.bus_journey_id)
        bus_call.bus_journey_id,
        bus_stop.bus_stop_id,
        bus_stop.stop_name,
        bus_stop.locality_name,
        bus_stop.indicator
    FROM bus_call
    INNER JOIN bus_stop
    ON bus_call.bus_stop_id = bus_stop.bus_stop_id
    ORDER BY
        bus_call.bus_journey_id,
        COALESCE(bus_call.plan_arr, bus_call.plan_dep),
        bus_call.bus_call_id
),
journey_end AS (
    SELECT DISTINCT ON (bus_call.bus_journey_id)
        bus_call.bus_journey_id,
        bus_stop.bus_stop_id,
        bus_stop.stop_name,
        bus_stop.locality_name,
        bus_stop.indicator
    FROM bus_call
    INNER JOIN bus_stop
    ON bus_call.bus_stop_id = bus_stop.bus_stop_id
    ORDER BY
        bus_call.bus_journey_id,
        COALESCE(bus_call.plan_arr, bus_call.plan_dep) DESC,
        bus_call.bus_call_id DESC
)
SELECT
    bus_leg_journey.bus_leg_id,
    ARRAY_AGG((
        bus_journey.bus_journey_id,
        bus_service.bus_service_id,
        bus_service.service_line,
        (
            journey_start.bus_stop_id,
            journey_start.stop_name,
            journey_start.locality_name,
            journey_start.indicator
        )::bus_leg_journey_stop_summary,
        (
            journey_end.bus_stop_id,
            journey_end.stop_name,
            journey_end.locality_name,
            journey_end.indicator
        )::bus_leg_journey_stop_summary,
        (
            leg_start.bus_stop_id,
            leg_start.stop_name,
            leg_start.locality_name,
            leg_start.indicator
        )::bus_leg_journey_stop_summary,
        (
            leg_end.bus_stop_id,
            leg_end.stop_name,
            leg_end.locality_name,
            leg_end.indicator
        )::bus_leg_journey_stop_summary
    )::bus_leg_journey_summary ORDER BY COALESCE(
        leg_board_call.plan_dep,
        leg_board_call.plan_arr,
        leg_board_call.act_dep,
        leg_board_call.act_arr
    ) ASC NULLS LAST, bus_leg_journey.bus_leg_journey_id) AS journeys,
    (ARRAY_AGG((
        bus_operator.bus_operator_id,
        bus_operator.operator_name,
        bus_operator.national_operator_code
    )::bus_operator_summary ORDER BY COALESCE(
        leg_board_call.plan_dep,
        leg_board_call.plan_arr,
        leg_board_call.act_dep,
        leg_board_call.act_arr
    ) ASC NULLS LAST, bus_leg_journey.bus_leg_journey_id))[1]
        AS operator
FROM bus_leg_journey
INNER JOIN bus_journey
ON bus_leg_journey.bus_journey_id = bus_journey.bus_journey_id
INNER JOIN bus_service
ON bus_journey.bus_service_id = bus_service.bus_service_id
INNER JOIN bus_operator
ON bus_service.bus_operator_id = bus_operator.bus_operator_id
INNER JOIN bus_call leg_board_call
ON bus_leg_journey.board_call_id = leg_board_call.bus_call_id
INNER JOIN bus_stop leg_start
ON leg_board_call.bus_stop_id = leg_start.bus_stop_id
INNER JOIN bus_call leg_alight_call
ON bus_leg_journey.alight_call_id = leg_alight_call.bus_call_id
INNER JOIN bus_stop leg_end
ON leg_alight_call.bus_stop_id = leg_end.bus_stop_id
INNER JOIN journey_start
ON journey_start.bus_journey_id = bus_journey.bus_journey_id
INNER JOIN journey_end
ON journey_end.bus_journey_id = bus_journey.bus_journey_id
GROUP BY bus_leg_journey.bus_leg_id;
