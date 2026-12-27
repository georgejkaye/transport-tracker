DROP FUNCTION IF EXISTS select_transport_user_train_class_count_by_user_id;
DROP FUNCTION IF EXISTS select_transport_user_train_class_by_user_id_order_count;
DROP FUNCTION IF EXISTS select_transport_user_train_class_by_user_id_and_class;

CREATE FUNCTION select_transport_user_train_class_count_by_user_id (
    p_user_id INTEGER_NOTNULL,
    p_start_datetime TIMESTAMP WITH TIME ZONE,
    p_end_datetime TIMESTAMP WITH TIME ZONE
)
RETURNS SETOF count_result
LANGUAGE sql
STABLE
AS
$$
SELECT COUNT(*)
FROM (
    SELECT train_leg_stock_class_summary_view.class_no
    FROM train_leg_stock_class_summary_view
    INNER JOIN transport_user_train_leg_summary_view
    ON train_leg_stock_class_summary_view.train_leg_id
        = transport_user_train_leg_summary_view.train_leg_id
    WHERE (
        p_start_datetime IS NULL
            OR p_start_datetime
                <= transport_user_train_leg_summary_view.board_datetime
    )
    AND (
        p_end_datetime IS NULL
            OR p_end_datetime
                > transport_user_train_leg_summary_view.alight_datetime
    )
    GROUP BY train_leg_stock_class_summary_view.class_no
);
$$;

CREATE FUNCTION select_transport_user_train_class_by_user_id_order_count (
    p_user_id INTEGER_NOTNULL,
    p_start_datetime TIMESTAMP WITH TIME ZONE,
    p_end_datetime TIMESTAMP WITH TIME ZONE,
    p_rows_to_return INTEGER,
    p_first_row INTEGER,
    p_descending BOOLEAN_NOTNULL
)
RETURNS SETOF transport_user_train_class_summary
LANGUAGE sql
STABLE
AS
$$
SELECT
    train_class_id,
    class_no,
    name,
    count,
    distance,
    duration
FROM (
    SELECT
        ROW_NUMBER() OVER (
            ORDER BY
                CASE WHEN p_descending THEN count END DESC,
                CASE WHEN NOT p_descending THEN count END ASC,
                train_leg_class_stock.duration,
                train_leg_class_stock.distance,
                train_leg_class_stock.class_no
        ) AS rownum,
        train_leg_class_stock.train_class_id,
        train_leg_class_stock.class_no,
        train_class.name,
        train_leg_class_stock.count,
        train_leg_class_stock.distance,
        train_leg_class_stock.duration
    FROM (
        SELECT
            train_leg_stock_class_summary_view.train_class_id,
            train_leg_stock_class_summary_view.class_no,
            COUNT(train_leg_stock_class_summary_view.*) AS count,
            SUM(train_leg_stock_class_summary_view.distance) AS distance,
            SUM(train_leg_stock_class_summary_view.duration) AS duration
        FROM transport_user_train_leg
        INNER JOIN train_leg_stock_class_summary_view
        ON transport_user_train_leg.train_leg_id
            = train_leg_stock_class_summary_view.train_leg_id
        WHERE transport_user_train_leg.user_id = p_user_id
        AND (
            (p_start_datetime IS NULL AND p_end_datetime IS NULL)
            OR EXISTS (
                SELECT 1
                FROM train_leg_summary_view
                WHERE train_leg_summary_view.train_leg_id
                    = train_leg_stock_class_summary_view.train_leg_id
                AND (
                    p_start_datetime IS NULL
                    OR train_leg_summary_view.board_datetime >= p_start_datetime
                )
                AND (
                    p_end_datetime IS NULL
                    OR train_leg_summary_view.board_datetime < p_end_datetime
                )
            )
        )
        GROUP BY
            train_leg_stock_class_summary_view.train_class_id,
            train_leg_stock_class_summary_view.class_no
    ) train_leg_class_stock
    INNER JOIN train_class
    ON train_leg_class_stock.train_class_id = train_class.train_class_id
)
WHERE (p_first_row IS NULL OR rownum >= p_first_row)
AND (
    (p_rows_to_return IS NULL OR p_first_row IS NULL)
    OR rownum < p_first_row + p_rows_to_return
)
ORDER BY
    CASE WHEN p_descending THEN count END DESC,
    CASE WHEN NOT p_descending THEN count END ASC,
    duration,
    distance,
    class_no;
$$;

CREATE FUNCTION select_transport_user_train_class_by_user_id_and_class (
    p_user_id INTEGER_NOTNULL,
    p_stock_class INTEGER_NOTNULL,
    p_start_datetime TIMESTAMP WITH TIME ZONE,
    p_end_datetime TIMESTAMP WITH TIME ZONE,
    p_rows_to_return INTEGER,
    p_first_row INTEGER,
    p_descending BOOLEAN_NOTNULL
)
RETURNS SETOF transport_user_train_class_details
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
        p_start_datetime IS NULL
        OR train_leg_summary_view.board_datetime >= p_start_datetime
    )
    AND (
        p_end_datetime IS NULL
        OR train_leg_summary_view.board_datetime < p_end_datetime
    )
), user_leg_ids AS (
    SELECT DISTINCT train_leg_id
    FROM user_legs
), class_segments AS (
    SELECT train_leg_stock_unit_segment_view.*
    FROM user_leg_ids
    INNER JOIN train_leg_stock_unit_segment_view
    ON user_leg_ids.train_leg_id
        = train_leg_stock_unit_segment_view.train_leg_id
    WHERE train_leg_stock_unit_segment_view.class_no = p_stock_class
), unit_legs AS (
    SELECT
        train_leg_id,
        train_class_id,
        class_no,
        train_subclass_id,
        subclass_no,
        train_vehicle_id,
        vehicle_no,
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
    FROM class_segments
    GROUP BY
        train_leg_id,
        train_class_id,
        class_no,
        train_subclass_id,
        subclass_no,
        train_vehicle_id,
        vehicle_no,
        cars
), leg_units AS (
    SELECT
        train_leg_id,
        train_class_id,
        class_no,
        ARRAY_AGG(
            (
                train_vehicle_id,
                vehicle_no,
                train_subclass_id,
                subclass_no,
                cars,
                segments,
                duration,
                distance
            )::transport_user_train_class_leg_unit_out_data
        ) AS units
    FROM unit_legs
    GROUP BY
        train_leg_id,
        train_class_id,
        class_no
), leg_stats AS (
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
        FROM class_segments
    ) distinct_segments
    GROUP BY
        train_leg_id,
        train_class_id,
        class_no
), leg_details AS (
    SELECT
        user_legs.user_id,
        leg_units.train_class_id,
        leg_units.class_no,
        train_class.name,
        user_legs.board_datetime,
        user_legs.train_leg_id,
        leg_stats.distance,
        leg_stats.duration,
        (
            user_legs.train_leg_id,
            user_legs.board_datetime,
            user_legs.board_station,
            user_legs.alight_station,
            user_legs.operator,
            user_legs.brand,
            leg_units.units,
            leg_stats.distance,
            leg_stats.duration
        )::transport_user_train_class_leg_out_data_notnull AS leg
    FROM user_legs
    INNER JOIN leg_units
    ON user_legs.train_leg_id = leg_units.train_leg_id
    INNER JOIN leg_stats
    ON leg_units.train_leg_id = leg_stats.train_leg_id
    AND leg_units.train_class_id = leg_stats.train_class_id
    INNER JOIN train_class
    ON leg_units.train_class_id = train_class.train_class_id
), ranked_legs AS (
    SELECT
        *,
        ROW_NUMBER() OVER (
            ORDER BY
                CASE WHEN p_descending THEN board_datetime END DESC,
                CASE WHEN NOT p_descending THEN board_datetime END ASC,
                CASE WHEN p_descending THEN train_leg_id END DESC,
                CASE WHEN NOT p_descending THEN train_leg_id END ASC
        ) AS rownum
    FROM leg_details
)
SELECT
    train_class_id,
    class_no,
    name,
    COUNT(*) AS count,
    SUM(distance) AS distance,
    SUM(duration) AS duration,
    ARRAY_AGG(
        leg
        ORDER BY rownum
    ) FILTER (
        WHERE (p_first_row IS NULL OR rownum >= p_first_row)
        AND (
            p_rows_to_return IS NULL
            OR p_first_row IS NULL
            OR rownum < p_first_row + p_rows_to_return
        )
    ) AS legs
FROM ranked_legs
GROUP BY
    user_id,
    train_class_id,
    class_no,
    name;
$$;
