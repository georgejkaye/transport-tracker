DROP VIEW IF EXISTS transport_user_train_leg_summary_view CASCADE;

CREATE VIEW transport_user_train_leg_summary_view AS
SELECT
    transport_user_train_leg.user_id,
    train_leg.train_leg_id,
    (
        train_leg_board_station.train_station_id,
        train_leg_board_station.station_crs,
        train_leg_board_station.station_name
    )::train_station_summary AS board_station,
    train_leg_boundary_time.board_time AS board_datetime,
    (
        train_leg_alight_station.train_station_id,
        train_leg_alight_station.station_crs,
        train_leg_alight_station.station_name
    )::train_station_summary AS alight_station,
    train_leg_boundary_time.alight_time AS alight_datetime,
    (
        train_operator.train_operator_id,
        train_operator.operator_code,
        train_operator.operator_name
    )::train_operator_reference AS operator,
    CASE
        WHEN train_service.train_brand_id IS NULL THEN NULL
        ELSE (
            train_brand.train_brand_id,
            train_brand.brand_code,
            train_brand.brand_name
        )::train_brand_reference
    END AS brand,
    train_leg.distance,
    train_leg_boundary_time.alight_time
        - train_leg_boundary_time.board_time AS duration,
    EXTRACT(
        HOUR FROM train_leg_end_call.act_arr - train_leg_end_call.plan_arr) * 60
        + EXTRACT(
            MINUTE FROM train_leg_end_call.act_arr - train_leg_end_call.plan_arr
        ) AS delay
FROM transport_user_train_leg
INNER JOIN train_leg
ON transport_user_train_leg.train_leg_id = train_leg.train_leg_id
INNER JOIN (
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
        ) AS alight_time
    FROM train_leg_call
    INNER JOIN train_call
    ON train_leg_call.arr_call_id = train_call.train_call_id
    OR train_leg_call.dep_call_id = train_call.train_call_id
    GROUP BY train_leg_call.train_leg_id
) train_leg_boundary_time
ON train_leg.train_leg_id = train_leg_boundary_time.train_leg_id
INNER JOIN train_call train_leg_start_call
ON train_leg_boundary_time.board_time
    = COALESCE(
        train_leg_start_call.plan_dep,
        train_leg_start_call.plan_arr,
        train_leg_start_call.act_dep,
        train_leg_start_call.act_arr
    )
INNER JOIN train_station train_leg_board_station
ON train_leg_start_call.train_station_id
    = train_leg_board_station.train_station_id
INNER JOIN train_call train_leg_end_call
ON train_leg_boundary_time.alight_time
    = COALESCE(
        train_leg_end_call.plan_arr,
        train_leg_end_call.plan_dep,
        train_leg_end_call.act_arr,
        train_leg_end_call.act_dep
    )
INNER JOIN train_station train_leg_alight_station
ON train_leg_end_call.train_station_id
    = train_leg_alight_station.train_station_id
INNER JOIN train_service
ON train_leg_start_call.train_service_id = train_service.train_service_id
INNER JOIN train_operator
ON train_service.train_operator_id = train_operator.train_operator_id
LEFT JOIN train_brand
ON train_service.train_brand_id = train_brand.train_brand_id;
