DROP FUNCTION IF EXISTS select_transport_user_train_class_by_user_id_and_class;
DROP FUNCTION IF EXISTS select_transport_user_train_class_by_user_id;
DROP FUNCTION IF EXISTS select_top_transport_user_train_classes_by_user_id;
DROP FUNCTION IF EXISTS select_transport_user_train_class_stats_by_user_id;
DROP FUNCTION IF EXISTS select_transport_user_train_unit_by_user_id_and_number;
DROP FUNCTION IF EXISTS select_transport_user_train_unit_by_user_id;
DROP FUNCTION IF EXISTS select_top_transport_user_train_units_by_user_id;
DROP FUNCTION IF EXISTS select_transport_user_train_unit_stats_by_user_id;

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
    SELECT train_leg_stock_class_summary_view.stock_class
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
    GROUP BY train_leg_stock_class_summary_view.stock_class
);
$$;

CREATE FUNCTION select_transport_user_train_class_by_user_id_order_count (
    p_user_id INTEGER_NOTNULL,
    p_start_date TIMESTAMP WITH TIME ZONE,
    p_end_date TIMESTAMP WITH TIME ZONE,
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
    stock_class,
    name,
    count,
    distance,
    duration
FROM (
    SELECT
        ROW_NUMBER() OVER (
            ORDER BY
                CASE WHEN p_descending THEN count END DESC,
                CASE WHEN NOT p_descending THEN count END ASC
        ) AS rownum,
        train_leg_class_stock.stock_class,
        train_stock.name,
        train_leg_class_stock.count,
        train_leg_class_stock.distance,
        train_leg_class_stock.duration
    FROM (
        SELECT
            train_leg_stock_class_summary_view.stock_class,
            COUNT(train_leg_stock_class_summary_view.*) AS count,
            SUM(train_leg_stock_class_summary_view.distance) AS distance,
            SUM(train_leg_stock_class_summary_view.duration) AS duration
        FROM transport_user_train_leg
        INNER JOIN train_leg_stock_class_summary_view
        ON transport_user_train_leg.train_leg_id
            = train_leg_stock_class_summary_view.train_leg_id
        WHERE transport_user_train_leg.user_id = p_user_id
        AND (
            (p_start_date IS NULL AND p_end_date IS NULL)
            OR EXISTS (
                SELECT 1
                FROM train_leg_summary_view
                WHERE train_leg_summary_view.train_leg_id
                    = train_leg_stock_class_summary_view.train_leg_id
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
            train_leg_stock_class_summary_view.stock_class
    ) train_leg_class_stock
    INNER JOIN train_stock
    ON train_leg_class_stock.stock_class = train_stock.stock_class
    ORDER BY train_leg_class_stock.stock_class
)
WHERE (p_first_row IS NULL OR rownum >= p_first_row)
AND (
    (p_rows_to_return IS NULL OR p_first_row IS NULL)
    OR rownum <= p_first_row + p_rows_to_return
)
ORDER BY
    CASE WHEN p_descending THEN count END DESC,
    CASE WHEN NOT p_descending THEN count END ASC;
$$;

CREATE FUNCTION select_transport_user_train_class_by_user_id_and_class (
    p_user_id INTEGER_NOTNULL,
    p_stock_class INTEGER_NOTNULL,
    p_start_date TIMESTAMP WITH TIME ZONE,
    p_end_date TIMESTAMP WITH TIME ZONE
)
RETURNS SETOF transport_user_train_class_details
LANGUAGE sql
AS
$$
SELECT
    train_leg_class_stock.stock_class,
    train_stock.name,
    train_leg_class_stock.count,
    train_leg_class_stock.distance,
    train_leg_class_stock.duration,
    train_leg_class_stock.legs
FROM (
    SELECT
        train_leg_stock_class_details_view.stock_class,
        COUNT(train_leg_stock_class_details_view.*) AS count,
        SUM(train_leg_stock_class_details_view.distance) AS distance,
        SUM(train_leg_stock_class_details_view.duration) AS duration,
        ARRAY_AGG(
            (
                train_leg_summary_view.train_leg_id,
                train_leg_summary_view.board_datetime,
                train_leg_summary_view.board_station,
                train_leg_summary_view.alight_station,
                train_leg_summary_view.operator,
                train_leg_summary_view.brand,
                train_leg_stock_class_details_view.units,
                train_leg_stock_class_details_view.distance,
                train_leg_stock_class_details_view.duration
            )::transport_user_train_class_leg_out_data
            ORDER BY train_leg_summary_view.board_datetime
        ) AS legs
    FROM train_leg_stock_class_details_view
    INNER JOIN train_leg_summary_view
    ON train_leg_stock_class_details_view.train_leg_id
        = train_leg_summary_view.train_leg_id
    INNER JOIN transport_user_train_leg
    ON train_leg_stock_class_details_view.train_leg_id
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
        train_leg_stock_class_details_view.stock_class
) train_leg_class_stock
INNER JOIN train_stock
ON train_leg_class_stock.stock_class = train_stock.stock_class
WHERE train_leg_class_stock.stock_class = p_stock_class;
$$;

CREATE FUNCTION select_transport_user_train_unit_by_user_id_and_number (
    p_user_id INTEGER_NOTNULL,
    p_stock_number INTEGER_NOTNULL,
    p_start_date TIMESTAMP WITH TIME ZONE,
    p_end_date TIMESTAMP WITH TIME ZONE
)
RETURNS SETOF transport_user_train_unit_details
LANGUAGE sql
AS
$$
SELECT
    train_leg_unit_stock.stock_number,
    train_leg_unit_stock.stock_class,
    train_leg_unit_stock.stock_subclass,
    train_leg_unit_stock.stock_cars,
    train_leg_unit_stock.count,
    train_leg_unit_stock.distance,
    train_leg_unit_stock.duration,
    train_leg_unit_stock.legs
FROM (
    SELECT
        train_leg_stock_unit_view.stock_number,
        train_leg_stock_unit_view.stock_class,
        train_leg_stock_unit_view.stock_subclass,
        train_leg_stock_unit_view.stock_cars,
        COUNT(train_leg_stock_unit_view.*) AS count,
        SUM(train_leg_stock_unit_view.distance) AS distance,
        SUM(train_leg_stock_unit_view.duration) AS duration,
        ARRAY_AGG(
            (
                train_leg_summary_view.train_leg_id,
                train_leg_summary_view.board_datetime,
                train_leg_summary_view.board_station,
                train_leg_summary_view.alight_station,
                train_leg_summary_view.operator,
                train_leg_summary_view.brand,
                train_leg_stock_unit_view.segments,
                train_leg_stock_unit_view.distance,
                train_leg_stock_unit_view.duration
            )::transport_user_train_unit_leg_out_data
            ORDER BY train_leg_summary_view.board_datetime
        ) AS legs
    FROM train_leg_stock_unit_view
    INNER JOIN train_leg_summary_view
    ON train_leg_stock_unit_view.train_leg_id
        = train_leg_summary_view.train_leg_id
    INNER JOIN transport_user_train_leg
    ON train_leg_stock_unit_view.train_leg_id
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
        train_leg_stock_unit_view.stock_number,
        train_leg_stock_unit_view.stock_class,
        train_leg_stock_unit_view.stock_subclass,
        train_leg_stock_unit_view.stock_cars
) train_leg_unit_stock
WHERE train_leg_unit_stock.stock_number = p_stock_number;
$$;

CREATE FUNCTION select_transport_user_train_unit_by_user_id (
    p_user_id INTEGER_NOTNULL,
    p_start_date TIMESTAMP WITH TIME ZONE,
    p_end_date TIMESTAMP WITH TIME ZONE
)
RETURNS SETOF transport_user_train_unit_summary
LANGUAGE sql
AS
$$
SELECT
    train_leg_unit_stock.stock_number,
    train_leg_unit_stock.stock_class,
    train_leg_unit_stock.stock_subclass,
    train_leg_unit_stock.stock_cars,
    train_leg_unit_stock.count,
    train_leg_unit_stock.distance,
    train_leg_unit_stock.duration
FROM (
    SELECT
        train_leg_stock_unit_summary_view.stock_number,
        train_leg_stock_unit_summary_view.stock_class,
        train_leg_stock_unit_summary_view.stock_subclass,
        train_leg_stock_unit_summary_view.stock_cars,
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
        -- TODO explicit stock unit table
        train_leg_stock_unit_summary_view.stock_number,
        train_leg_stock_unit_summary_view.stock_class,
        train_leg_stock_unit_summary_view.stock_subclass,
        train_leg_stock_unit_summary_view.stock_cars
) train_leg_unit_stock
ORDER BY train_leg_unit_stock.stock_number;
$$;

CREATE FUNCTION select_top_transport_user_train_units_by_user_id (
    p_user_id INTEGER_NOTNULL,
    p_start_date TIMESTAMP WITH TIME ZONE,
    p_end_date TIMESTAMP WITH TIME ZONE,
    p_rows_to_return INTEGER_NOTNULL
)
RETURNS SETOF transport_user_train_unit_summary
LANGUAGE sql
AS
$$
SELECT
    train_leg_unit_stock.stock_number,
    train_leg_unit_stock.stock_class,
    train_leg_unit_stock.stock_subclass,
    train_leg_unit_stock.stock_cars,
    train_leg_unit_stock.count,
    train_leg_unit_stock.distance,
    train_leg_unit_stock.duration
FROM (
    SELECT
        train_leg_stock_unit_summary_view.stock_number,
        train_leg_stock_unit_summary_view.stock_class,
        train_leg_stock_unit_summary_view.stock_subclass,
        train_leg_stock_unit_summary_view.stock_cars,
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
        -- TODO explicit stock unit table
        train_leg_stock_unit_summary_view.stock_number,
        train_leg_stock_unit_summary_view.stock_class,
        train_leg_stock_unit_summary_view.stock_subclass,
        train_leg_stock_unit_summary_view.stock_cars
) train_leg_unit_stock
ORDER BY
    train_leg_unit_stock.count DESC,
    train_leg_unit_stock.distance DESC,
    train_leg_unit_stock.duration DESC
LIMIT p_rows_to_return;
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
        train_leg_stock_unit_summary_view.stock_number,
        train_leg_stock_unit_summary_view.stock_class,
        train_leg_stock_unit_summary_view.stock_subclass,
        train_leg_stock_unit_summary_view.stock_cars,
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
        -- TODO explicit stock unit table
        train_leg_stock_unit_summary_view.stock_number,
        train_leg_stock_unit_summary_view.stock_class,
        train_leg_stock_unit_summary_view.stock_subclass,
        train_leg_stock_unit_summary_view.stock_cars
) train_leg_unit_stock
$$;