DROP FUNCTION IF EXISTS select_transport_user_train_station_count;
DROP FUNCTION IF EXISTS select_transport_user_train_stations_user_id_order_visits;
DROP FUNCTION IF EXISTS select_transport_user_train_station_by_user_id_and_station_id;
DROP FUNCTION IF EXISTS select_transport_user_train_station_by_user_id_and_station_crs;

CREATE FUNCTION select_transport_user_train_station_count (
    p_user_id INTEGER_NOTNULL,
    p_start_datetime TIMESTAMP WITH TIME ZONE,
    p_end_datetime TIMESTAMP WITH TIME ZONE
)
RETURNS SETOF count_result
LANGUAGE sql
AS
$$
SELECT COUNT(*)
FROM (
    SELECT train_station_id
    FROM train_station_leg_view
    INNER JOIN transport_user_train_leg
    ON train_station_leg_view.train_leg_id = transport_user_train_leg.train_leg_id
    WHERE user_id = p_user_id
    AND (p_start_datetime IS NULL OR p_start_datetime <= board_datetime)
    AND (p_end_datetime IS NULL OR p_end_datetime > alight_datetime)
    GROUP BY train_station_id
);
$$;

CREATE FUNCTION select_transport_user_train_stations_user_id_order_visits (
    p_user_id INTEGER_NOTNULL,
    p_start_datetime TIMESTAMP WITH TIME ZONE,
    p_end_datetime TIMESTAMP WITH TIME ZONE,
    p_first_row INTEGER,
    p_rows_to_return INTEGER,
    p_descending BOOLEAN_NOTNULL
)
RETURNS SETOF transport_user_train_station_summary
LANGUAGE sql
AS
$$
SELECT
    train_station_id,
    station_crs,
    station_name,
    operator,
    brand,
    boards,
    alights,
    calls
FROM (
    SELECT
        ROW_NUMBER() OVER (
            ORDER BY
                CASE WHEN p_descending THEN boards + alights END DESC,
                CASE WHEN NOT p_descending THEN boards + alights END ASC,
                CASE WHEN p_descending THEN calls END DESC,
                CASE WHEN NOT p_descending THEN calls END ASC
        ) AS rownum,
        train_station_id,
        station_crs,
        station_name,
        operator,
        brand,
        boards,
        alights,
        calls
    FROM (
        SELECT
            train_station_summary_view.train_station_id,
            train_station_summary_view.station_crs,
            train_station_summary_view.station_name,
            train_station_summary_view.operator,
            train_station_summary_view.brand,
            train_station_leg_stat.boards,
            train_station_leg_stat.alights,
            train_station_leg_stat.total
                - train_station_leg_stat.boards
                - train_station_leg_stat.alights
                AS calls
        FROM train_station_summary_view
        INNER JOIN (
            SELECT
                train_station_leg_view.train_station_id,
                COUNT(*) AS total,
                COUNT(
                    CASE
                    WHEN
                        COALESCE(
                            (train_station_leg_view.dep).plan,
                            (train_station_leg_view.dep).act
                        ) = train_leg_summary_view.board_datetime
                    THEN 1
                    END
                ) AS boards,
                COUNT(
                    CASE
                    WHEN
                        COALESCE(
                            (train_station_leg_view.arr).plan,
                            (train_station_leg_view.arr).act
                        ) = train_leg_summary_view.alight_datetime
                    THEN 1
                    END
                ) AS alights
            FROM train_station_leg_view
            INNER JOIN train_leg_summary_view
            ON train_station_leg_view.train_leg_id = train_leg_summary_view.train_leg_id
            INNER JOIN transport_user_train_leg
            ON train_station_leg_view.train_leg_id
                = transport_user_train_leg.train_leg_id
            WHERE transport_user_train_leg.user_id = p_user_id
            AND (
                p_start_datetime IS NULL
                OR train_leg_summary_view.board_datetime >= p_start_datetime
            )
            AND (
                p_end_datetime IS NULL
                OR train_leg_summary_view.alight_datetime < p_end_datetime
            )
            GROUP BY
                train_station_leg_view.train_station_id
        ) train_station_leg_stat
        ON train_station_summary_view.train_station_id
            = train_station_leg_stat.train_station_id
        ORDER BY station_name ASC
    )
)
WHERE (p_first_row IS NULL OR rownum >= p_first_row)
AND (
    (p_rows_to_return IS NULL OR p_first_row IS NULL)
    OR rownum < p_first_row + p_rows_to_return
);
$$;

CREATE FUNCTION select_transport_user_train_station_by_user_id_and_station_id (
    p_user_id INTEGER_NOTNULL,
    p_train_station_id INTEGER_NOTNULL,
    p_start_datetime TIMESTAMP WITH TIME ZONE,
    p_end_datetime TIMESTAMP WITH TIME ZONE,
    p_rows_to_return INTEGER,
    p_first_row INTEGER,
    p_descending BOOLEAN_NOTNULL
)
RETURNS SETOF transport_user_train_station_details
LANGUAGE sql
AS
$$
WITH ranked_station_legs AS (
    SELECT
        train_station_leg_view.*,
        ROW_NUMBER() OVER (
            PARTITION BY train_station_leg_view.train_station_id
            ORDER BY
                CASE WHEN p_descending THEN train_station_leg_view.board_datetime END DESC,
                CASE WHEN NOT p_descending THEN train_station_leg_view.board_datetime END ASC,
                CASE WHEN p_descending THEN train_station_leg_view.train_leg_id END DESC,
                CASE WHEN NOT p_descending THEN train_station_leg_view.train_leg_id END ASC,
                CASE WHEN p_descending THEN train_station_leg_view.call_index END DESC,
                CASE WHEN NOT p_descending THEN train_station_leg_view.call_index END ASC
        ) AS rownum
    FROM train_station_leg_view
    INNER JOIN transport_user_train_leg
    ON train_station_leg_view.train_leg_id
        = transport_user_train_leg.train_leg_id
    WHERE transport_user_train_leg.user_id = p_user_id
    AND (
        p_start_datetime IS NULL
        OR train_station_leg_view.board_datetime >= p_start_datetime
    )
    AND (
        p_end_datetime IS NULL
        OR train_station_leg_view.alight_datetime < p_end_datetime
    )
)
SELECT
    train_station_summary_view.train_station_id,
    train_station_summary_view.station_crs,
    train_station_summary_view.station_name,
    train_station_summary_view.operator,
    train_station_summary_view.brand,
    train_station_leg_stat.boards,
    train_station_leg_stat.alights,
    train_station_leg_stat.total
        - train_station_leg_stat.boards
        - train_station_leg_stat.alights
        AS calls,
    train_station_leg_stat.legs
FROM train_station_summary_view
INNER JOIN (
    SELECT
        ranked_station_legs.train_station_id,
        COUNT(*) AS total,
        COUNT(
            CASE
            WHEN
                COALESCE(
                    (ranked_station_legs.dep).plan,
                    (ranked_station_legs.dep).act
                ) = ranked_station_legs.board_datetime
            THEN 1
            END
        ) AS boards,
        COUNT(
            CASE
            WHEN
                COALESCE(
                    (ranked_station_legs.arr).plan,
                    (ranked_station_legs.arr).act
                ) = ranked_station_legs.alight_datetime
            THEN 1
            END
        ) AS alights,
        ARRAY_AGG(
            (
                ranked_station_legs.train_leg_id,
                ranked_station_legs.board_station,
                ranked_station_legs.alight_station,
                ranked_station_legs.arr,
                ranked_station_legs.dep,
                ranked_station_legs.operator,
                ranked_station_legs.brand,
                ranked_station_legs.call_index,
                ranked_station_legs.calls_before,
                ranked_station_legs.calls_after
            )::transport_user_train_station_leg_summary
            ORDER BY ranked_station_legs.rownum
        ) FILTER (
            WHERE (p_first_row IS NULL OR ranked_station_legs.rownum >= p_first_row)
            AND (
                p_rows_to_return IS NULL
                OR p_first_row IS NULL
                OR ranked_station_legs.rownum < p_first_row + p_rows_to_return
            )
        ) AS legs
    FROM ranked_station_legs
    GROUP BY
        ranked_station_legs.train_station_id
) train_station_leg_stat
ON train_station_summary_view.train_station_id
    = train_station_leg_stat.train_station_id
WHERE train_station_summary_view.train_station_id = p_train_station_id;
$$;

CREATE FUNCTION select_transport_user_train_station_by_user_id_and_station_crs (
    p_user_id INTEGER_NOTNULL,
    p_station_crs TEXT_NOTNULL,
    p_start_datetime TIMESTAMP WITH TIME ZONE,
    p_end_datetime TIMESTAMP WITH TIME ZONE,
    p_rows_to_return INTEGER,
    p_first_row INTEGER,
    p_descending BOOLEAN_NOTNULL
)
RETURNS SETOF transport_user_train_station_details
LANGUAGE sql
AS
$$
WITH ranked_station_legs AS (
    SELECT
        train_station_leg_view.*,
        ROW_NUMBER() OVER (
            PARTITION BY train_station_leg_view.train_station_id
            ORDER BY
                CASE WHEN p_descending THEN train_station_leg_view.board_datetime END DESC,
                CASE WHEN NOT p_descending THEN train_station_leg_view.board_datetime END ASC,
                CASE WHEN p_descending THEN train_station_leg_view.train_leg_id END DESC,
                CASE WHEN NOT p_descending THEN train_station_leg_view.train_leg_id END ASC,
                CASE WHEN p_descending THEN train_station_leg_view.call_index END DESC,
                CASE WHEN NOT p_descending THEN train_station_leg_view.call_index END ASC
        ) AS rownum
    FROM train_station_leg_view
    INNER JOIN transport_user_train_leg
    ON train_station_leg_view.train_leg_id
        = transport_user_train_leg.train_leg_id
    WHERE transport_user_train_leg.user_id = p_user_id
    AND (
        p_start_datetime IS NULL
        OR train_station_leg_view.board_datetime >= p_start_datetime
    )
    AND (
        p_end_datetime IS NULL
        OR train_station_leg_view.alight_datetime < p_end_datetime
    )
)
SELECT
    train_station_summary_view.train_station_id,
    train_station_summary_view.station_crs,
    train_station_summary_view.station_name,
    train_station_summary_view.operator,
    train_station_summary_view.brand,
    train_station_leg_stat.boards,
    train_station_leg_stat.alights,
    train_station_leg_stat.total
        - train_station_leg_stat.boards
        - train_station_leg_stat.alights
        AS calls,
    train_station_leg_stat.legs
FROM train_station_summary_view
INNER JOIN (
    SELECT
        ranked_station_legs.train_station_id,
        COUNT(*) AS total,
        COUNT(
            CASE
            WHEN
                COALESCE(
                    (ranked_station_legs.dep).plan,
                    (ranked_station_legs.dep).act
                ) = ranked_station_legs.board_datetime
            THEN 1
            END
        ) AS boards,
        COUNT(
            CASE
            WHEN
                COALESCE(
                    (ranked_station_legs.arr).plan,
                    (ranked_station_legs.arr).act
                ) = ranked_station_legs.alight_datetime
            THEN 1
            END
        ) AS alights,
        ARRAY_AGG(
            (
                ranked_station_legs.train_leg_id,
                ranked_station_legs.board_station,
                ranked_station_legs.alight_station,
                ranked_station_legs.arr,
                ranked_station_legs.dep,
                ranked_station_legs.operator,
                ranked_station_legs.brand,
                ranked_station_legs.call_index,
                ranked_station_legs.calls_before,
                ranked_station_legs.calls_after
            )::transport_user_train_station_leg_summary
            ORDER BY ranked_station_legs.rownum
        ) FILTER (
            WHERE (p_first_row IS NULL OR ranked_station_legs.rownum >= p_first_row)
            AND (
                p_rows_to_return IS NULL
                OR p_first_row IS NULL
                OR ranked_station_legs.rownum < p_first_row + p_rows_to_return
            )
        ) AS legs
    FROM ranked_station_legs
    GROUP BY
        ranked_station_legs.train_station_id
) train_station_leg_stat
ON train_station_summary_view.train_station_id
    = train_station_leg_stat.train_station_id
WHERE UPPER(train_station_summary_view.station_crs) = UPPER(p_station_crs);
$$;
