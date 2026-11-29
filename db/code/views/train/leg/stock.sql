DROP VIEW IF EXISTS train_leg_stock_segment_view CASCADE;
DROP VIEW IF EXISTS train_leg_stock_class_view CASCADE;
DROP VIEW IF EXISTS train_leg_stock_unit_view CASCADE;

CREATE OR REPLACE VIEW train_leg_stock_segment_view AS
WITH train_stock_segment_view
AS (
    SELECT
        train_stock_segment.train_stock_segment_id,
        train_call_start.train_service_id,
        train_call_start.train_call_id AS start_train_call_id,
        COALESCE(
            train_call_start.plan_dep,
            train_call_start.act_dep
        ) AS start_time,
        train_call_end.train_call_id AS end_train_call_id,
        COALESCE(
            train_call_end.plan_arr,
            train_call_end.act_arr
        ) AS end_time
    FROM train_stock_segment
    INNER JOIN train_call train_call_start
    ON train_stock_segment.start_call = train_call_start.train_call_id
    INNER JOIN train_call train_call_end
    ON train_stock_segment.end_call = train_call_end.train_call_id
), train_leg_call_stock_segment_view AS (
    SELECT
        train_leg_call.train_leg_id,
        train_leg_call.train_leg_call_id,
        train_call_arr.train_service_id AS arr_service_id,
        train_call_dep.train_service_id AS dep_service_id,
        train_call_arr.train_call_id AS train_call_arr_id,
        COALESCE(train_call_arr.plan_arr, train_call_arr.act_arr)
            AS train_call_arr_time,
        train_stock_segment_arr.train_stock_segment_id
            AS train_call_arr_stock_segment_id,
        train_call_dep.train_call_id AS train_call_dep_id,
        COALESCE(train_call_dep.plan_dep, train_call_dep.act_dep)
            AS train_call_dep_time,
        train_stock_segment_dep.train_stock_segment_id
            AS train_call_dep_stock_segment_id
    FROM train_leg_call
    LEFT JOIN train_call train_call_arr
    ON train_leg_call.arr_call_id = train_call_arr.train_call_id
    LEFT JOIN train_stock_segment_view train_stock_segment_arr
    ON train_call_arr.train_service_id = train_stock_segment_arr.train_service_id
    AND
        train_stock_segment_arr.start_time
            <= COALESCE(train_call_arr.plan_arr, train_call_arr.act_arr)
    AND
        COALESCE(train_call_arr.plan_arr, train_call_arr.act_arr)
            <= train_stock_segment_arr.end_time
    LEFT JOIN train_call train_call_dep
    ON train_leg_call.dep_call_id = train_call_dep.train_call_id
    LEFT JOIN train_stock_segment_view train_stock_segment_dep
    ON train_call_dep.train_service_id = train_stock_segment_dep.train_service_id
    AND train_stock_segment_dep.start_time
        <= COALESCE(train_call_dep.plan_dep, train_call_dep.act_dep)
    AND COALESCE(train_call_dep.plan_dep, train_call_dep.act_dep)
        <= train_stock_segment_dep.end_time
)
SELECT
    train_leg_stock_segment_start.train_leg_id,
    train_leg_stock_segment_start.train_service_id,
    train_leg_stock_segment_start.train_call_dep_stock_segment_id
        AS train_stock_segment_id,
    train_call_start.train_call_id AS start_call_id,
    train_station_start.train_station_id AS start_station_id,
    train_station_start.station_crs AS start_station_crs,
    train_station_start.station_name AS start_station_name,
    train_call_start.plan_dep AS start_call_plan_dep,
    train_call_start.act_dep AS start_call_act_dep,
    COALESCE(
        train_leg_call_start.mileage,
        train_call_start.mileage
     ) AS start_call_mileage,
    train_call_end.train_call_id AS end_call_id,
    train_station_end.train_station_id AS end_station_id,
    train_station_end.station_crs AS end_station_crs,
    train_station_end.station_name AS end_station_name,
    train_call_end.plan_arr AS end_call_plan_arr,
    train_call_end.act_arr AS end_call_act_arr,
    COALESCE(
        train_leg_call_end.mileage,
        train_call_end.mileage
    ) AS end_call_mileage,
    -- TODO make mileage better
    COALESCE(
        train_leg_call_end.mileage - train_leg_call_start.mileage,
        train_leg.distance
    ) AS distance,
    COALESCE(train_call_end.act_arr, train_call_end.plan_arr)
        - COALESCE(train_call_start.act_dep, train_call_start.plan_dep)
        AS duration
FROM (
    SELECT
        train_leg_id,
        dep_service_id AS train_service_id,
        train_call_dep_stock_segment_id,
        MIN(train_call_dep_time) AS start_call_time
    FROM train_leg_call_stock_segment_view
    WHERE train_call_dep_stock_segment_id IS NOT NULL
    GROUP BY
        train_leg_id,
        dep_service_id,
        train_call_dep_stock_segment_id
) train_leg_stock_segment_start
INNER JOIN train_call train_call_start
ON train_leg_stock_segment_start.start_call_time
    = COALESCE(train_call_start.plan_dep, train_call_start.act_dep)
AND train_leg_stock_segment_start.train_service_id
    = train_call_start.train_service_id
INNER JOIN train_leg_call train_leg_call_start
ON train_call_start.train_call_id = train_leg_call_start.dep_call_id
AND train_leg_stock_segment_start.train_leg_id
    = train_leg_call_start.train_leg_id
INNER JOIN train_station train_station_start
ON train_call_start.train_station_id = train_station_start.train_station_id
INNER JOIN (
    SELECT
        train_leg_id,
        arr_service_id AS train_service_id,
        train_call_arr_stock_segment_id,
        MAX(train_call_arr_time) AS end_call_time
    FROM train_leg_call_stock_segment_view
    WHERE train_call_arr_stock_segment_id IS NOT NULL
    GROUP BY
        train_leg_id,
        train_service_id,
        train_call_arr_stock_segment_id
) train_leg_stock_segment_end
ON train_leg_stock_segment_start.train_leg_id
    = train_leg_stock_segment_end.train_leg_id
AND train_leg_stock_segment_start.train_call_dep_stock_segment_id
    = train_leg_stock_segment_end.train_call_arr_stock_segment_id
INNER JOIN train_call train_call_end
ON train_leg_stock_segment_end.end_call_time
    = COALESCE(train_call_end.plan_arr, train_call_end.act_arr)
AND train_leg_stock_segment_end.train_service_id
    = train_call_end.train_service_id
INNER JOIN train_leg_call train_leg_call_end
ON train_call_end.train_call_id = train_leg_call_end.arr_call_id
AND train_leg_stock_segment_end.train_leg_id
    = train_leg_call_end.train_leg_id
INNER JOIN train_station train_station_end
ON train_call_end.train_station_id = train_station_end.train_station_id
-- TODO make mileages less hacky
INNER JOIN train_leg
ON train_leg_stock_segment_start.train_leg_id = train_leg.train_leg_id;

CREATE OR REPLACE VIEW train_leg_stock_unit_segment AS
SELECT
    train_leg_stock_report_unit_view.train_leg_id,
    train_leg_stock_report_unit_view.train_stock_segment_id,
    train_leg_stock_report_unit_view.stock_class,
    train_leg_stock_report_unit_view.stock_subclass,
    train_leg_stock_report_unit_view.stock_number,
    train_leg_stock_report_unit_view.stock_cars,
    (
        train_station_start.train_station_id,
        train_station_start.station_name,
        train_station_start.station_crs
    )::train_station_summary AS stock_start_station,
    train_call_start.plan_dep,
    train_call_start.act_dep,
    (
        train_station_end.train_station_id,
        train_station_end.station_name,
        train_station_end.station_crs
    )::train_station_summary AS stock_end_station,
    train_call_end.plan_arr,
    train_call_end.act_arr,
    train_leg_stock_report_unit_view.distance,
    train_leg_stock_report_unit_view.end_time
        - train_leg_stock_report_unit_view.start_time AS duration
FROM (
    SELECT
        train_leg_stock_segment_view.train_leg_id,
        train_leg_stock_segment_view.train_stock_segment_id,
        train_stock_report.stock_class,
        train_stock_report.stock_subclass,
        train_stock_report.stock_number,
        train_stock_report.stock_cars,
        MAX(train_leg_stock_segment_view.end_call_mileage)
            - MIN(train_leg_stock_segment_view.start_call_mileage)
            AS distance,
        MIN(
            COALESCE(
                train_leg_stock_segment_view.start_call_act_dep,
                train_leg_stock_segment_view.start_call_plan_dep
            )
        ) AS start_time,
        MAX(
            COALESCE(
                train_leg_stock_segment_view.end_call_act_arr,
                train_leg_stock_segment_view.end_call_plan_arr
            )
        ) AS end_time
    FROM train_leg_stock_segment_view
    INNER JOIN train_stock_segment_report
    ON train_leg_stock_segment_view.train_stock_segment_id
        = train_stock_segment_report.train_stock_segment_id
    INNER JOIN train_stock_report
    ON train_stock_segment_report.train_stock_report_id
        = train_stock_report.train_stock_report_id
    GROUP BY
        train_leg_id,
        stock_number,
        stock_class,
        stock_subclass,
        stock_cars,
        train_leg_stock_segment_view.train_stock_segment_id
) train_leg_stock_report_unit_view
INNER JOIN train_leg_call train_leg_call_start
ON train_leg_stock_report_unit_view.train_leg_id = train_leg_call_start.train_leg_id
INNER JOIN train_call train_call_start
ON train_leg_call_start.dep_call_id = train_call_start.train_call_id
AND train_leg_stock_report_unit_view.start_time
    = COALESCE(train_call_start.act_dep, train_call_start.plan_dep)
INNER JOIN train_station train_station_start
ON train_call_start.train_station_id = train_station_start.train_station_id
INNER JOIN train_leg_call train_leg_call_end
ON train_leg_stock_report_unit_view.train_leg_id = train_leg_call_end.train_leg_id
INNER JOIN train_call train_call_end
ON train_leg_call_end.arr_call_id = train_call_end.train_call_id
AND train_leg_stock_report_unit_view.end_time
    = COALESCE(train_call_end.act_arr, train_call_end.plan_arr)
LEFT JOIN train_station train_station_end
ON train_call_end.train_station_id = train_station_end.train_station_id;

CREATE OR REPLACE VIEW train_leg_stock_view AS
SELECT
    train_leg_stock_unit_segment.train_leg_id,
    train_leg_stock_unit_segment.stock_class,
    train_leg_stock_unit_segment.stock_subclass,
    train_leg_stock_unit_segment.stock_number,
    train_leg_stock_unit_segment.stock_cars,
    ARRAY_AGG(
        (
            stock_start_station,
            plan_dep,
            act_dep,
            stock_end_station,
            plan_arr,
            act_arr
        )::transport_user_train_leg_unit_segment_out_data
        ORDER BY plan_dep
    ) AS segments,
    SUM(train_leg_stock_unit_segment.distance) AS distance,
    SUM(train_leg_stock_unit_segment.duration) AS duration
FROM train_leg_stock_unit_segment
GROUP BY
    train_leg_stock_unit_segment.train_leg_id,
    train_leg_stock_unit_segment.stock_class,
    train_leg_stock_unit_segment.stock_subclass,
    train_leg_stock_unit_segment.stock_number,
    train_leg_stock_unit_segment.stock_cars;

CREATE OR REPLACE VIEW train_leg_stock_class_stats_view AS
SELECT
    train_leg_id,
    stock_class,
    SUM(distance) AS distance,
    SUM(duration) AS duration
FROM (
    SELECT
        train_leg_id,
        train_stock_segment_id,
        stock_class,
        (segments[1]).distance,
        (segments[1]).duration
    FROM (
        SELECT
            train_leg_id,
            train_stock_segment_id,
            stock_class,
            ARRAY_AGG(train_leg_stock_unit_segment.*) AS segments
        FROM train_leg_stock_unit_segment
        GROUP BY
            train_leg_id,
            train_stock_segment_id,
            stock_class
    )
)
GROUP BY
    train_leg_id,
    stock_class;

CREATE OR REPLACE VIEW train_leg_stock_class_view AS
SELECT
    train_leg_stock_class.train_leg_id,
    train_leg_stock_class.stock_class,
    train_leg_stock_class.units,
    train_leg_stock_class_stats_view.distance,
    train_leg_stock_class_stats_view.duration
FROM (
    SELECT
        train_leg_stock_view.train_leg_id,
        train_leg_stock_view.stock_class,
        ARRAY_AGG(
            (
                train_leg_stock_view.stock_number,
                train_leg_stock_view.stock_subclass,
                train_leg_stock_view.stock_cars,
                train_leg_stock_view.segments,
                train_leg_stock_view.duration,
                train_leg_stock_view.distance
            )::transport_user_train_class_leg_unit_out_data
        ) AS units
    FROM train_leg_stock_view
    GROUP BY
        train_leg_stock_view.train_leg_id,
        train_leg_stock_view.stock_class
) train_leg_stock_class
INNER JOIN train_leg_stock_class_stats_view
ON train_leg_stock_class.train_leg_id
    = train_leg_stock_class_stats_view.train_leg_id
AND train_leg_stock_class.stock_class
    = train_leg_stock_class_stats_view.stock_class;

CREATE OR REPLACE VIEW train_leg_stock_unit_stats_view AS
SELECT
    train_leg_stock_segment_view.train_leg_id,
    train_stock_report.stock_number,
    -- TODO stock unit table
    train_stock_report.stock_class,
    train_stock_report.stock_subclass,
    train_stock_report.stock_cars,
    SUM(train_leg_stock_segment_view.distance) AS distance,
    SUM(train_leg_stock_segment_view.duration) AS duration
FROM train_leg_stock_segment_view
INNER JOIN train_stock_segment_report
ON train_leg_stock_segment_view.train_stock_segment_id
    = train_stock_segment_report.train_stock_segment_id
INNER JOIN train_stock_report
ON train_stock_segment_report.train_stock_report_id
    = train_stock_report.train_stock_report_id
WHERE train_stock_report.stock_number IS NOT NULL
GROUP BY
    train_leg_stock_segment_view.train_leg_id,
    train_stock_report.stock_number,
    train_stock_report.stock_class,
    train_stock_report.stock_subclass,
    train_stock_report.stock_cars;

CREATE OR REPLACE VIEW train_leg_stock_unit_view AS
SELECT
    train_leg_stock_view.train_leg_id,
    train_leg_stock_view.stock_number,
    train_leg_stock_view.stock_class,
    train_leg_stock_view.stock_subclass,
    train_leg_stock_view.stock_cars,
    train_leg_stock_view.segments,
    train_leg_stock_unit_stats_view.distance,
    train_leg_stock_unit_stats_view.duration
FROM train_leg_stock_view
INNER JOIN train_leg_stock_unit_stats_view
ON train_leg_stock_view.train_leg_id
    = train_leg_stock_unit_stats_view.train_leg_id
AND train_leg_stock_view.stock_number
    = train_leg_stock_unit_stats_view.stock_number;