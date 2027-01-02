DROP FUNCTION IF EXISTS select_transport_user_train_unit_count_by_user_id;
DROP FUNCTION IF EXISTS select_transport_user_train_unit_by_user_id_order_count;
DROP FUNCTION IF EXISTS select_transport_user_train_unit_by_user_id_and_unit_no;
DROP FUNCTION IF EXISTS select_transport_user_train_unit_stats_by_user_id;
DROP FUNCTION IF EXISTS select_transport_user_units_by_user_id_and_operator;

CREATE FUNCTION select_transport_user_train_unit_count_by_user_id (
    p_user_id INTEGER_NOTNULL,
    p_start_datetime TIMESTAMP WITH TIME ZONE,
    p_end_datetime TIMESTAMP WITH TIME ZONE
)
RETURNS SETOF count_result
LANGUAGE sql
STABLE
AS
$$
SELECT COUNT(DISTINCT train_leg_stock_unit_summary_view.train_vehicle_id)
FROM transport_user_train_leg
INNER JOIN train_leg_stock_unit_summary_view
ON transport_user_train_leg.train_leg_id
    = train_leg_stock_unit_summary_view.train_leg_id
WHERE transport_user_train_leg.user_id = p_user_id
AND train_leg_stock_unit_summary_view.train_vehicle_id IS NOT NULL
AND (
    (p_start_datetime IS NULL AND p_end_datetime IS NULL)
    OR EXISTS (
        SELECT 1
        FROM train_leg_summary_view
        WHERE train_leg_summary_view.train_leg_id
            = train_leg_stock_unit_summary_view.train_leg_id
        AND (
            p_start_datetime IS NULL
            OR train_leg_summary_view.board_datetime >= p_start_datetime
        )
        AND (
            p_end_datetime IS NULL
            OR train_leg_summary_view.alight_datetime < p_end_datetime
        )
    )
);
$$;

CREATE FUNCTION select_transport_user_train_unit_by_user_id_order_count (
    p_user_id INTEGER_NOTNULL,
    p_start_date TIMESTAMP WITH TIME ZONE,
    p_end_date TIMESTAMP WITH TIME ZONE,
    p_rows_to_return INTEGER,
    p_first_row INTEGER,
    p_descending BOOLEAN_NOTNULL
)
RETURNS SETOF transport_user_train_unit_summary
LANGUAGE sql
STABLE
AS
$$
SELECT
    train_vehicle_id,
    vehicle_no,
    train_class_id,
    class_no,
    train_subclass_id,
    subclass_no,
    cars,
    count,
    distance,
    duration
FROM (
    SELECT
        ROW_NUMBER() OVER (
            ORDER BY
                CASE WHEN p_descending THEN unit_count END DESC,
                CASE WHEN NOT p_descending THEN unit_count END ASC,
                distance,
                duration,
                vehicle_no
        ) AS rownum,
        train_leg_unit_stock.train_vehicle_id,
        train_leg_unit_stock.vehicle_no,
        train_leg_unit_stock.train_class_id,
        train_leg_unit_stock.class_no,
        train_leg_unit_stock.train_subclass_id,
        train_leg_unit_stock.subclass_no,
        train_leg_unit_stock.cars,
        train_leg_unit_stock.unit_count AS count,
        train_leg_unit_stock.distance,
        train_leg_unit_stock.duration
    FROM (
        SELECT
            train_leg_stock_unit_summary_view.train_vehicle_id,
            train_leg_stock_unit_summary_view.vehicle_no,
            train_leg_stock_unit_summary_view.train_class_id,
            train_leg_stock_unit_summary_view.class_no,
            train_leg_stock_unit_summary_view.train_subclass_id,
            train_leg_stock_unit_summary_view.subclass_no,
            train_leg_stock_unit_summary_view.cars,
            COUNT(*) AS unit_count,
            SUM(train_leg_stock_unit_summary_view.distance) AS distance,
            SUM(train_leg_stock_unit_summary_view.duration) AS duration
        FROM transport_user_train_leg
        INNER JOIN train_leg_stock_unit_summary_view
        ON transport_user_train_leg.train_leg_id
            = train_leg_stock_unit_summary_view.train_leg_id
        WHERE transport_user_train_leg.user_id = p_user_id
        AND train_leg_stock_unit_summary_view.train_vehicle_id IS NOT NULL
        AND (
            (p_start_date IS NULL AND p_end_date IS NULL)
            OR EXISTS (
                SELECT 1
                FROM train_leg_summary_view
                WHERE train_leg_summary_view.train_leg_id
                    = train_leg_stock_unit_summary_view.train_leg_id
                AND (
                    p_start_date IS NULL
                    OR train_leg_summary_view.board_datetime >= p_start_date
                )
                AND (
                    p_end_date IS NULL
                    OR train_leg_summary_view.board_datetime < p_end_date
                )
            )
        )
        GROUP BY
            train_leg_stock_unit_summary_view.train_vehicle_id,
            train_leg_stock_unit_summary_view.vehicle_no,
            train_leg_stock_unit_summary_view.train_class_id,
            train_leg_stock_unit_summary_view.class_no,
            train_leg_stock_unit_summary_view.train_subclass_id,
            train_leg_stock_unit_summary_view.subclass_no,
            train_leg_stock_unit_summary_view.cars
    ) train_leg_unit_stock
)
WHERE (p_first_row IS NULL OR rownum >= p_first_row)
AND (
    (p_rows_to_return IS NULL OR p_first_row IS NULL)
    OR rownum < p_first_row + p_rows_to_return
)
ORDER BY
    CASE WHEN p_descending THEN count END DESC,
    CASE WHEN NOT p_descending THEN count END ASC,
    distance,
    duration,
    class_no
$$;

CREATE FUNCTION select_transport_user_train_unit_by_user_id_and_unit_no (
    p_user_id INTEGER_NOTNULL,
    p_unit_number INTEGER_NOTNULL,
    p_start_date TIMESTAMP WITH TIME ZONE,
    p_end_date TIMESTAMP WITH TIME ZONE,
    p_rows_to_return INTEGER,
    p_first_row INTEGER,
    p_descending BOOLEAN_NOTNULL
)
RETURNS SETOF transport_user_train_unit_details
LANGUAGE sql
STABLE
AS
$$
WITH user_legs AS (
    SELECT
        transport_user_train_leg.user_id,
        train_leg_summary_view.train_leg_id,
        train_leg_summary_view.board_datetime,
        train_leg_summary_view.board_station,
        train_leg_summary_view.alight_station,
        train_leg_summary_view.operator,
        train_leg_summary_view.brand
    FROM transport_user_train_leg
    INNER JOIN train_leg_summary_view
    ON transport_user_train_leg.train_leg_id
        = train_leg_summary_view.train_leg_id
    WHERE transport_user_train_leg.user_id = p_user_id
    AND (
        p_start_date IS NULL
        OR train_leg_summary_view.board_datetime >= p_start_date
    )
    AND (
        p_end_date IS NULL
        OR train_leg_summary_view.board_datetime < p_end_date
    )
), user_leg_ids AS (
    SELECT DISTINCT train_leg_id
    FROM user_legs
), unit_segments AS (
    SELECT train_leg_stock_unit_segment_view.*
    FROM user_leg_ids
    INNER JOIN train_leg_stock_unit_segment_view
    ON user_leg_ids.train_leg_id
        = train_leg_stock_unit_segment_view.train_leg_id
    WHERE train_leg_stock_unit_segment_view.vehicle_no = p_unit_number
), unit_legs AS (
    SELECT
        train_leg_id,
        train_vehicle_id,
        vehicle_no,
        train_class_id,
        class_no,
        train_subclass_id,
        subclass_no,
        cars,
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
        SUM(distance) AS distance,
        SUM(duration) AS duration
    FROM unit_segments
    GROUP BY
        train_leg_id,
        train_vehicle_id,
        vehicle_no,
        train_class_id,
        class_no,
        train_subclass_id,
        subclass_no,
        cars
), unit_leg_details AS (
    SELECT
        user_legs.user_id,
        unit_legs.train_vehicle_id,
        unit_legs.vehicle_no,
        unit_legs.train_class_id,
        unit_legs.class_no,
        unit_legs.train_subclass_id,
        unit_legs.subclass_no,
        unit_legs.cars,
        user_legs.board_datetime,
        user_legs.train_leg_id,
        unit_legs.distance,
        unit_legs.duration,
        (
            user_legs.train_leg_id,
            user_legs.board_datetime,
            user_legs.board_station,
            user_legs.alight_station,
            user_legs.operator,
            user_legs.brand,
            unit_legs.segments,
            unit_legs.distance,
            unit_legs.duration
        )::transport_user_train_unit_leg_out_data AS leg
    FROM user_legs
    INNER JOIN unit_legs
    ON user_legs.train_leg_id = unit_legs.train_leg_id
), ranked_unit_legs AS (
    SELECT
        *,
        ROW_NUMBER() OVER (
            PARTITION BY
                train_vehicle_id,
                vehicle_no,
                train_class_id,
                class_no,
                train_subclass_id,
                subclass_no,
                cars
            ORDER BY
                CASE WHEN p_descending THEN board_datetime END DESC,
                CASE WHEN NOT p_descending THEN board_datetime END ASC,
                CASE WHEN p_descending THEN train_leg_id END DESC,
                CASE WHEN NOT p_descending THEN train_leg_id END ASC
        ) AS rownum
    FROM unit_leg_details
)
SELECT
    train_vehicle_id,
    vehicle_no,
    train_class_id,
    class_no,
    train_subclass_id,
    subclass_no,
    cars,
    COUNT(*) AS unit_count,
    SUM(distance) AS distance,
    SUM(duration) AS duration,
    ARRAY_AGG(leg ORDER BY rownum) FILTER (
        WHERE (p_first_row IS NULL OR rownum >= p_first_row)
        AND (
            p_rows_to_return IS NULL
            OR p_first_row IS NULL
            OR rownum < p_first_row + p_rows_to_return
        )
    ) AS unit_legs
FROM ranked_unit_legs
GROUP BY
    user_id,
    train_vehicle_id,
    vehicle_no,
    train_class_id,
    class_no,
    train_subclass_id,
    subclass_no,
    cars;
$$;

CREATE FUNCTION select_transport_user_train_unit_stats_by_user_id (
    p_user_id INTEGER_NOTNULL,
    p_start_date TIMESTAMP WITH TIME ZONE,
    p_end_date TIMESTAMP WITH TIME ZONE
)
RETURNS SETOF transport_user_train_unit_stats
LANGUAGE sql
AS
$$
SELECT
    COUNT(*) AS count
FROM (
    SELECT
        train_leg_stock_unit_summary_view.train_vehicle_id,
        train_leg_stock_unit_summary_view.vehicle_no,
        train_leg_stock_unit_summary_view.train_class_id,
        train_leg_stock_unit_summary_view.class_no,
        train_leg_stock_unit_summary_view.train_subclass_id,
        train_leg_stock_unit_summary_view.subclass_no,
        train_leg_stock_unit_summary_view.cars,
        COUNT(train_leg_stock_unit_summary_view.*) AS count,
        SUM(train_leg_stock_unit_summary_view.distance) AS distance,
        SUM(train_leg_stock_unit_summary_view.duration) AS duration
    FROM train_leg_stock_unit_summary_view
    INNER JOIN train_leg_summary_view
    ON train_leg_stock_unit_summary_view.train_leg_id
        = train_leg_summary_view.train_leg_id
    INNER JOIN transport_user_train_leg
    ON train_leg_stock_unit_summary_view.train_leg_id
        = transport_user_train_leg.train_leg_id
    WHERE transport_user_train_leg.user_id = p_user_id
    AND (
        p_start_date IS NULL
        OR train_leg_summary_view.board_datetime >= p_start_date
    )
    AND (
        p_end_date IS NULL
        OR train_leg_summary_view.board_datetime < p_end_date
    )
    GROUP BY
        user_id,
        train_leg_stock_unit_summary_view.train_vehicle_id,
        train_leg_stock_unit_summary_view.vehicle_no,
        train_leg_stock_unit_summary_view.train_class_id,
        train_leg_stock_unit_summary_view.class_no,
        train_leg_stock_unit_summary_view.train_subclass_id,
        train_leg_stock_unit_summary_view.subclass_no,
        train_leg_stock_unit_summary_view.cars
) train_leg_unit_stock
$$;

CREATE FUNCTION select_transport_user_units_by_user_id_and_operator (
    p_user_id INTEGER_NOTNULL,
    p_operator_id INTEGER_NOTNULL
)
RETURNS SETOF train_vehicle_reference
LANGUAGE sql
AS
$$
SELECT
    train_vehicle.train_vehicle_id,
    train_vehicle.vehicle_no,
    train_vehicle.name
FROM train_leg_stock_unit_summary_view
INNER JOIN train_vehicle
ON train_leg_stock_unit_summary_view.train_vehicle_id
    = train_vehicle.train_vehicle_id
INNER JOIN transport_user_train_leg
ON train_leg_stock_unit_summary_view.train_leg_id
    = transport_user_train_leg.train_leg_id
INNER JOIN train_vehicle_operator
ON train_vehicle.train_vehicle_id
    = train_vehicle_operator.train_vehicle_id
WHERE transport_user_train_leg.user_id = p_user_id
AND train_vehicle_operator.train_operator_id = p_operator_id;
$$;
