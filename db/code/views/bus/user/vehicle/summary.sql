DROP VIEW IF EXISTS transport_user_bus_vehicle_leg_summary_view CASCADE;

CREATE VIEW transport_user_bus_vehicle_leg_summary_view AS
WITH selected_leg_journey AS (
    SELECT DISTINCT ON (bus_leg_journey.bus_leg_id)
        bus_leg_journey.bus_leg_id,
        bus_leg_journey.bus_journey_id,
        bus_leg_journey.board_call_id,
        bus_leg_journey.alight_call_id
    FROM bus_leg_journey
    INNER JOIN bus_call board_call
    ON bus_leg_journey.board_call_id = board_call.bus_call_id
    ORDER BY
        bus_leg_journey.bus_leg_id,
        COALESCE(
            board_call.plan_dep,
            board_call.plan_arr,
            board_call.act_dep,
            board_call.act_arr
        ) ASC NULLS LAST,
        bus_leg_journey.bus_leg_journey_id ASC
),
leg_times AS (
    SELECT
        transport_user_bus_leg.user_id,
        bus_journey.bus_vehicle_id AS vehicle_id,
        (
            SELECT (
                bus_operator.bus_operator_id,
                bus_operator.operator_name,
                bus_operator.national_operator_code
            )::bus_operator_summary
            FROM bus_vehicle_operator
            INNER JOIN bus_operator
            ON bus_vehicle_operator.bus_operator_id = bus_operator.bus_operator_id
            WHERE bus_vehicle_operator.bus_vehicle_id = bus_journey.bus_vehicle_id
            AND bus_vehicle_operator.dates @> COALESCE(
                board_call.act_dep,
                board_call.act_arr,
                board_call.plan_dep,
                board_call.plan_arr
            )::date
        ) AS operator,
        selected_leg_journey.bus_leg_id AS leg_id,
        COALESCE(
            board_call.act_dep,
            board_call.act_arr,
            board_call.plan_dep,
            board_call.plan_arr
        ) AS board_datetime,
        COALESCE(
            alight_call.act_arr,
            alight_call.act_dep,
            alight_call.plan_arr,
            alight_call.plan_dep
        ) AS alight_datetime
    FROM transport_user_bus_leg
    INNER JOIN selected_leg_journey
    ON transport_user_bus_leg.bus_leg_id = selected_leg_journey.bus_leg_id
    INNER JOIN bus_journey
    ON selected_leg_journey.bus_journey_id = bus_journey.bus_journey_id
    INNER JOIN bus_call board_call
    ON selected_leg_journey.board_call_id = board_call.bus_call_id
    INNER JOIN bus_call alight_call
    ON selected_leg_journey.alight_call_id = alight_call.bus_call_id
)
SELECT
    user_id,
    vehicle_id,
    operator,
    leg_id,
    board_datetime,
    alight_datetime,
    CASE
        WHEN alight_datetime >= board_datetime
        THEN alight_datetime - board_datetime
        ELSE NULL
    END AS duration
FROM leg_times
WHERE vehicle_id IS NOT NULL;
