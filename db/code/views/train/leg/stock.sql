DROP VIEW IF EXISTS train_stock_segment_boundary_view CASCADE;
DROP VIEW IF EXISTS train_leg_call_stock_segment_view CASCADE;
DROP VIEW IF EXISTS train_leg_stock_segment_endpoint_view CASCADE;
DROP VIEW IF EXISTS train_leg_stock_segment_view CASCADE;
DROP VIEW IF EXISTS train_leg_stock_class_details_view CASCADE;
DROP VIEW IF EXISTS train_leg_stock_unit_view CASCADE;
DROP VIEW IF EXISTS train_leg_stock_view CASCADE;
DROP VIEW IF EXISTS train_leg_stock_summary_view CASCADE;

CREATE OR REPLACE VIEW train_stock_segment_boundary_view AS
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
ON train_stock_segment.end_call = train_call_end.train_call_id;

CREATE OR REPLACE VIEW train_leg_call_stock_segment_view AS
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
LEFT JOIN train_stock_segment_boundary_view train_stock_segment_arr
ON train_call_arr.train_service_id = train_stock_segment_arr.train_service_id
AND train_stock_segment_arr.start_time
    <= COALESCE(train_call_arr.plan_arr, train_call_arr.act_arr)
AND COALESCE(train_call_arr.plan_arr, train_call_arr.act_arr)
    <= train_stock_segment_arr.end_time
LEFT JOIN train_call train_call_dep
ON train_leg_call.dep_call_id = train_call_dep.train_call_id
LEFT JOIN train_stock_segment_boundary_view train_stock_segment_dep
ON train_call_dep.train_service_id = train_stock_segment_dep.train_service_id
AND train_stock_segment_dep.start_time
    <= COALESCE(train_call_dep.plan_dep, train_call_dep.act_dep)
AND COALESCE(train_call_dep.plan_dep, train_call_dep.act_dep)
    <= train_stock_segment_dep.end_time;

CREATE OR REPLACE VIEW train_leg_stock_segment_endpoint_view AS
SELECT
    train_leg_stock_segment_start.train_leg_id,
    train_leg_stock_segment_start.train_service_id,
    train_leg_stock_segment_start.train_stock_segment_id,
    train_leg_stock_segment_start.start_call_id,
    train_leg_stock_segment_end.train_service_id AS end_train_service_id,
    train_leg_stock_segment_end.end_call_id
FROM (
    SELECT DISTINCT ON (
        train_leg_id,
        dep_service_id,
        train_call_dep_stock_segment_id
    )
        train_leg_id,
        dep_service_id AS train_service_id,
        train_call_dep_stock_segment_id AS train_stock_segment_id,
        train_call_dep_id AS start_call_id
    FROM train_leg_call_stock_segment_view
    WHERE train_call_dep_stock_segment_id IS NOT NULL
    ORDER BY
        train_leg_id,
        dep_service_id,
        train_call_dep_stock_segment_id,
        train_call_dep_time,
        train_call_dep_id
) train_leg_stock_segment_start
INNER JOIN (
    SELECT DISTINCT ON (
        train_leg_id,
        arr_service_id,
        train_call_arr_stock_segment_id
    )
        train_leg_id,
        arr_service_id AS train_service_id,
        train_call_arr_stock_segment_id AS train_stock_segment_id,
        train_call_arr_id AS end_call_id
    FROM train_leg_call_stock_segment_view
    WHERE train_call_arr_stock_segment_id IS NOT NULL
    ORDER BY
        train_leg_id,
        arr_service_id,
        train_call_arr_stock_segment_id,
        train_call_arr_time DESC,
        train_call_arr_id DESC
) train_leg_stock_segment_end
ON train_leg_stock_segment_start.train_leg_id
    = train_leg_stock_segment_end.train_leg_id
AND train_leg_stock_segment_start.train_stock_segment_id
    = train_leg_stock_segment_end.train_stock_segment_id;

CREATE OR REPLACE VIEW train_leg_stock_segment_view AS
SELECT
    train_leg_stock_segment_endpoint_view.train_leg_id,
    train_leg_stock_segment_endpoint_view.train_service_id,
    train_leg_stock_segment_endpoint_view.train_stock_segment_id,
    train_call_start.train_call_id AS start_call_id,
    (
        train_station_start.train_station_id,
        train_station_start.station_crs,
        train_station_start.station_name
    )::train_station_summary AS start_station,
    (
        train_call_start.plan_dep,
        train_call_start.act_dep
    )::call_times AS start_dep,
    train_call_end.train_call_id AS end_call_id,
    (
        train_station_end.train_station_id,
        train_station_end.station_crs,
        train_station_end.station_name
    )::train_station_summary AS end_station,
    (
        train_call_end.plan_arr,
        train_call_end.act_arr
    )::call_times AS end_arr,
    -- TODO make mileage better
    COALESCE(
        train_leg_call_end.mileage - train_leg_call_start.mileage,
        train_leg.distance
    ) AS distance,
    COALESCE(train_call_end.act_arr, train_call_end.plan_arr)
        - COALESCE(train_call_start.act_dep, train_call_start.plan_dep)
        AS duration
FROM train_leg_stock_segment_endpoint_view
INNER JOIN train_call train_call_start
ON train_leg_stock_segment_endpoint_view.start_call_id
    = train_call_start.train_call_id
AND train_leg_stock_segment_endpoint_view.train_service_id
    = train_call_start.train_service_id
INNER JOIN train_leg_call train_leg_call_start
ON train_call_start.train_call_id = train_leg_call_start.dep_call_id
AND train_leg_stock_segment_endpoint_view.train_leg_id
    = train_leg_call_start.train_leg_id
INNER JOIN train_station train_station_start
ON train_call_start.train_station_id = train_station_start.train_station_id
INNER JOIN train_call train_call_end
ON train_leg_stock_segment_endpoint_view.end_call_id
    = train_call_end.train_call_id
AND train_leg_stock_segment_endpoint_view.end_train_service_id
    = train_call_end.train_service_id
INNER JOIN train_leg_call train_leg_call_end
ON train_call_end.train_call_id = train_leg_call_end.arr_call_id
AND train_leg_stock_segment_endpoint_view.train_leg_id
    = train_leg_call_end.train_leg_id
INNER JOIN train_station train_station_end
ON train_call_end.train_station_id = train_station_end.train_station_id
-- TODO make mileages less hacky
INNER JOIN train_leg
ON train_leg_stock_segment_endpoint_view.train_leg_id = train_leg.train_leg_id;

CREATE OR REPLACE VIEW train_leg_stock_unit_segment_view AS
SELECT DISTINCT
    train_leg_stock_segment_view.train_leg_id,
    train_leg_stock_segment_view.train_stock_segment_id,
    train_class.train_class_id,
    train_class.class_no,
    train_subclass.train_subclass_id,
    train_subclass.subclass_no,
    train_vehicle.train_vehicle_id,
    train_vehicle.vehicle_no,
    COALESCE(train_stock_report.stock_cars, train_vehicle.cars) AS cars,
    train_leg_stock_segment_view.start_station AS stock_start_station,
    (train_leg_stock_segment_view.start_dep).plan AS plan_dep,
    (train_leg_stock_segment_view.start_dep).act AS act_dep,
    train_leg_stock_segment_view.end_station AS stock_end_station,
    (train_leg_stock_segment_view.end_arr).plan AS plan_arr,
    (train_leg_stock_segment_view.end_arr).act AS act_arr,
    train_leg_stock_segment_view.distance,
    train_leg_stock_segment_view.duration
FROM train_leg_stock_segment_view
INNER JOIN train_stock_segment_report
ON train_leg_stock_segment_view.train_stock_segment_id
    = train_stock_segment_report.train_stock_segment_id
INNER JOIN train_stock_report
ON train_stock_segment_report.train_stock_report_id
    = train_stock_report.train_stock_report_id
LEFT JOIN train_class
ON train_stock_report.train_class_id = train_class.train_class_id
LEFT JOIN train_subclass
ON train_stock_report.train_subclass_id
    = train_subclass.train_subclass_id
LEFT JOIN train_vehicle
ON train_stock_report.train_vehicle_id
    = train_vehicle.train_vehicle_id;

CREATE OR REPLACE VIEW train_leg_stock_summary_view AS
SELECT
    train_leg_stock_unit_segment_view.train_leg_id,
    train_leg_stock_unit_segment_view.train_class_id,
    train_leg_stock_unit_segment_view.class_no,
    train_leg_stock_unit_segment_view.train_subclass_id,
    train_leg_stock_unit_segment_view.subclass_no,
    train_leg_stock_unit_segment_view.vehicle_no,
    train_leg_stock_unit_segment_view.cars,
    SUM(train_leg_stock_unit_segment_view.distance) AS distance,
    SUM(train_leg_stock_unit_segment_view.duration) AS duration
FROM train_leg_stock_unit_segment_view
GROUP BY
    train_leg_stock_unit_segment_view.train_leg_id,
    train_leg_stock_unit_segment_view.train_class_id,
    train_leg_stock_unit_segment_view.class_no,
    train_leg_stock_unit_segment_view.train_subclass_id,
    train_leg_stock_unit_segment_view.subclass_no,
    train_leg_stock_unit_segment_view.train_vehicle_id,
    train_leg_stock_unit_segment_view.vehicle_no,
    train_leg_stock_unit_segment_view.cars;

CREATE OR REPLACE VIEW train_leg_stock_view AS
SELECT
    train_leg_stock_unit_segment_view.train_leg_id,
    train_leg_stock_unit_segment_view.train_class_id,
    train_leg_stock_unit_segment_view.class_no,
    train_leg_stock_unit_segment_view.train_subclass_id,
    train_leg_stock_unit_segment_view.subclass_no,
    train_leg_stock_unit_segment_view.train_vehicle_id,
    train_leg_stock_unit_segment_view.vehicle_no,
    train_leg_stock_unit_segment_view.cars,
    ARRAY_AGG(
        (
            stock_start_station,
            plan_dep,
            act_dep,
            stock_end_station,
            plan_arr,
            act_arr
        )::transport_user_train_leg_unit_segment_out_data
        ORDER BY COALESCE(plan_dep, act_dep)
    ) AS segments,
    SUM(train_leg_stock_unit_segment_view.distance) AS distance,
    SUM(train_leg_stock_unit_segment_view.duration) AS duration
FROM train_leg_stock_unit_segment_view
GROUP BY
    train_leg_stock_unit_segment_view.train_leg_id,
    train_leg_stock_unit_segment_view.train_class_id,
    train_leg_stock_unit_segment_view.class_no,
    train_leg_stock_unit_segment_view.train_subclass_id,
    train_leg_stock_unit_segment_view.subclass_no,
    train_leg_stock_unit_segment_view.train_vehicle_id,
    train_leg_stock_unit_segment_view.vehicle_no,
    train_leg_stock_unit_segment_view.cars;

CREATE OR REPLACE VIEW train_leg_stock_class_summary_view AS
SELECT
    train_leg_id,
    train_class_id,
    class_no,
    SUM(distance) AS distance,
    SUM(duration) AS duration
FROM (
    SELECT DISTINCT
        train_leg_id,
        train_stock_segment_id,
        train_class_id,
        class_no,
        distance,
        duration
    FROM train_leg_stock_unit_segment_view
)
GROUP BY
    train_leg_id,
    train_class_id,
    class_no;

CREATE OR REPLACE VIEW train_leg_stock_class_details_view AS
SELECT
    train_leg_stock_class.train_leg_id,
    train_leg_stock_class.train_class_id,
    train_leg_stock_class.class_no,
    train_leg_stock_class.units,
    train_leg_stock_class_summary_view.distance,
    train_leg_stock_class_summary_view.duration
FROM (
    SELECT
        train_leg_stock_view.train_leg_id,
        train_leg_stock_view.train_class_id,
        train_leg_stock_view.class_no,
        ARRAY_AGG(
            (
                train_leg_stock_view.train_vehicle_id,
                train_leg_stock_view.vehicle_no,
                train_leg_stock_view.train_subclass_id,
                train_leg_stock_view.subclass_no,
                train_leg_stock_view.cars,
                train_leg_stock_view.segments,
                train_leg_stock_view.duration,
                train_leg_stock_view.distance
            )::transport_user_train_class_leg_unit_out_data
        ) AS units
    FROM train_leg_stock_view
    GROUP BY
        train_leg_stock_view.train_leg_id,
        train_leg_stock_view.train_class_id,
        train_leg_stock_view.class_no
) train_leg_stock_class
INNER JOIN train_leg_stock_class_summary_view
ON train_leg_stock_class.train_leg_id
    = train_leg_stock_class_summary_view.train_leg_id
AND train_leg_stock_class.train_class_id
    = train_leg_stock_class_summary_view.train_class_id;

CREATE OR REPLACE VIEW train_leg_stock_unit_summary_view AS
SELECT
    train_leg_id,
    train_vehicle_id,
    vehicle_no,
    train_class_id,
    class_no,
    train_subclass_id,
    subclass_no,
    cars,
    SUM(distance) AS distance,
    SUM(duration) AS duration
FROM train_leg_stock_unit_segment_view
WHERE vehicle_no IS NOT NULL
GROUP BY
    train_leg_id,
    train_vehicle_id,
    vehicle_no,
    train_class_id,
    class_no,
    train_subclass_id,
    subclass_no,
    cars;

CREATE OR REPLACE VIEW train_leg_stock_unit_view AS
SELECT
    train_leg_stock_view.train_leg_id,
    train_leg_stock_view.train_vehicle_id,
    train_leg_stock_view.vehicle_no,
    train_leg_stock_view.train_class_id,
    train_leg_stock_view.class_no,
    train_leg_stock_view.train_subclass_id,
    train_leg_stock_view.subclass_no,
    train_leg_stock_view.cars,
    train_leg_stock_view.segments,
    train_leg_stock_unit_summary_view.distance,
    train_leg_stock_unit_summary_view.duration
FROM train_leg_stock_view
INNER JOIN train_leg_stock_unit_summary_view
ON train_leg_stock_view.train_leg_id
    = train_leg_stock_unit_summary_view.train_leg_id
AND train_leg_stock_view.train_vehicle_id
    = train_leg_stock_unit_summary_view.train_vehicle_id
AND train_leg_stock_view.train_class_id
    = train_leg_stock_unit_summary_view.train_class_id
AND train_leg_stock_view.train_subclass_id
    = train_leg_stock_unit_summary_view.train_subclass_id
AND train_leg_stock_view.cars
    = train_leg_stock_unit_summary_view.cars;