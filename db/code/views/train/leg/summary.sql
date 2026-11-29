DROP VIEW IF EXISTS train_leg_summary_view CASCADE;

CREATE OR REPLACE VIEW train_leg_summary_view AS
SELECT
    train_leg_boundary_time.train_leg_id,
    train_leg_start_call.train_call_id AS board_call_id,
    train_leg_boundary_time.board_time AS board_time,
    (
        train_leg_start_station.train_station_id,
        train_leg_start_station.station_crs,
        train_leg_start_station.station_name
    )::train_station_summary AS board_station,
    train_leg_end_call.train_call_id AS alight_call_id,
    train_leg_boundary_time.leg_end_time AS alight_time,
    (
        train_leg_end_station.train_station_id,
        train_leg_end_station.station_crs,
        train_leg_end_station.station_name
    )::train_station_summary AS alight_station,
    (
        train_operator.train_operator_id,
        train_operator.operator_code,
        train_operator.operator_name
    )::train_operator_summary AS operator,
    CASE
        WHEN train_brand.train_brand_id IS NULL
        THEN NULL
        ELSE (
            train_brand.train_brand_id,
            train_brand.brand_code,
            train_brand.brand_name
        )::train_brand_summary
    END AS brand,
    train_leg_boundary_time.total_calls
FROM (
    SELECT
        train_leg_call.train_leg_id,
        MIN(
            COALESCE(
                train_call.plan_dep,
                train_call.plan_arr,
                train_call.act_dep,
                train_call.act_arr
            )
        ) AS board_time,
        MAX(
            COALESCE(
                train_call.plan_arr,
                train_call.plan_dep,
                train_call.act_arr,
                train_call.act_dep
            )
        ) AS leg_end_time,
        COUNT(*) AS total_calls
    FROM train_leg_call
    INNER JOIN train_call
    ON train_leg_call.arr_call_id = train_call.train_call_id
    OR train_leg_call.dep_call_id = train_call.train_call_id
    GROUP BY train_leg_call.train_leg_id
) train_leg_boundary_time
INNER JOIN train_call train_leg_start_call
ON train_leg_boundary_time.board_time
= COALESCE(
    train_leg_start_call.plan_dep,
    train_leg_start_call.plan_arr,
    train_leg_start_call.act_dep,
    train_leg_start_call.act_arr
)
INNER JOIN train_station train_leg_start_station
ON train_leg_start_call.train_station_id
= train_leg_start_station.train_station_id
INNER JOIN train_call train_leg_end_call
ON train_leg_boundary_time.leg_end_time
= COALESCE(
    train_leg_end_call.plan_arr,
    train_leg_end_call.plan_dep,
    train_leg_end_call.act_arr,
    train_leg_end_call.act_dep
)
INNER JOIN train_station train_leg_end_station
ON train_leg_end_call.train_station_id
= train_leg_end_station.train_station_id
INNER JOIN train_service
ON train_leg_start_call.train_service_id = train_service.train_service_id
INNER JOIN train_operator
ON train_service.train_operator_id = train_operator.train_operator_id
LEFT JOIN train_brand
ON train_service.train_brand_id = train_brand.train_brand_id;