DROP VIEW IF EXISTS train_station_points_view CASCADE;
DROP VIEW IF EXISTS train_station_summary_view CASCADE;
DROP VIEW IF EXISTS train_station_leg_view CASCADE;

CREATE VIEW train_station_points_view AS
SELECT
    train_station.train_station_id,
    train_station.station_crs,
    train_station.station_name,
    ARRAY_AGG(
        (
            train_station_point.platform,
            train_station_point.latitude,
            train_station_point.longitude
        )::train_station_point_out_data
        ORDER BY train_station_point.platform
    ) AS platform_points
FROM train_station
INNER JOIN train_station_point
ON train_station.train_station_id = train_station_point.train_station_id
GROUP BY
    train_station.train_station_id,
    train_station.station_crs,
    train_station.station_name;

CREATE VIEW train_station_summary_view AS
SELECT
    train_station.train_station_id,
    train_station.station_crs,
    train_station.station_name,
    (
        train_operator.train_operator_id,
        train_operator.operator_code,
        train_operator.operator_name
    )::train_operator_reference AS operator,
    CASE
    WHEN train_brand.train_brand_id IS NULL
    THEN
        NULL
    ELSE
        (
            train_brand.train_brand_id,
            train_brand.brand_code,
            train_brand.brand_name
        )::train_brand_reference
    END AS brand
FROM train_station
INNER JOIN train_operator
ON train_station.train_operator_id = train_operator.train_operator_id
LEFT JOIN train_brand
ON train_station.train_brand_id = train_brand.train_brand_id;

CREATE OR REPLACE VIEW train_station_leg_view AS
WITH train_station_leg_call_view
AS (
    SELECT
        COALESCE(
            arr_train_call.train_station_id,
            dep_train_call.train_station_id
        ) AS train_station_id,
        train_leg_call.train_leg_id,
        train_leg_call.train_leg_call_id,
        arr_train_call.train_call_id AS arr_train_call_id,
        (
            arr_train_call.plan_arr,
            arr_train_call.act_arr
        )::call_times AS arr,
        dep_train_call.train_call_id AS dep_train_call_id,
        (
            dep_train_call.plan_dep,
            dep_train_call.act_dep
        )::call_times AS dep,
        COALESCE(
            arr_train_call.plan_arr,
            dep_train_call.plan_dep,
            arr_train_call.act_arr,
            dep_train_call.act_dep
        ) AS sort_call_time
    FROM train_leg_call
    LEFT JOIN train_call arr_train_call
    ON train_leg_call.arr_call_id = arr_train_call.train_call_id
    LEFT JOIN train_call dep_train_call
    ON train_leg_call.dep_call_id = dep_train_call.train_call_id
)
SELECT
    train_station_leg_call_view.train_station_id,
    train_station_leg_call_view.train_leg_id,
    train_leg_summary_view.board_datetime,
    train_leg_summary_view.alight_datetime,
    train_leg_summary_view.board_station,
    train_leg_summary_view.alight_station,
    train_station_leg_call_view.arr,
    train_station_leg_call_view.dep,
    train_leg_summary_view.operator,
    train_leg_summary_view.brand,
    train_station_leg_call_before.calls_before,
    train_station_leg_call_before.calls_before AS call_index,
    train_leg_summary_view.total_calls
        - (train_station_leg_call_before.calls_before + 1) AS calls_after
FROM train_station_leg_call_view
INNER JOIN train_leg_summary_view
ON train_station_leg_call_view.train_leg_id
    = train_leg_summary_view.train_leg_id
LEFT JOIN train_call arr_train_call
ON train_station_leg_call_view.arr_train_call_id = arr_train_call.train_call_id
LEFT JOIN train_call dep_train_call
ON train_station_leg_call_view.dep_train_call_id = dep_train_call.train_call_id
LEFT JOIN (
    SELECT
        train_station_leg_call_view.train_station_id,
        train_station_leg_call_view.train_leg_id,
        COUNT(before_train_station_leg_call_view.*) - 1 AS calls_before
    FROM train_station_leg_call_view
    INNER JOIN train_station_leg_call_view before_train_station_leg_call_view
    ON train_station_leg_call_view.train_leg_id
        = before_train_station_leg_call_view.train_leg_id
    AND train_station_leg_call_view.sort_call_time
        >= before_train_station_leg_call_view.sort_call_time
    GROUP BY
        train_station_leg_call_view.train_station_id,
        train_station_leg_call_view.train_leg_id
) train_station_leg_call_before
ON train_station_leg_call_view.train_station_id
    = train_station_leg_call_before.train_station_id
AND train_station_leg_call_view.train_leg_id
    = train_station_leg_call_before.train_leg_id;
