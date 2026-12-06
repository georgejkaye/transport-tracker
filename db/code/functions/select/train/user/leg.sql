DROP FUNCTION IF EXISTS select_longest_distance_transport_user_train_legs_by_user_id CASCADE;
DROP FUNCTION IF EXISTS select_shortest_distance_transport_user_train_legs_by_user_id CASCADE;
DROP FUNCTION IF EXISTS select_longest_duration_transport_user_train_legs_by_user_id CASCADE;
DROP FUNCTION IF EXISTS select_shortest_duration_transport_user_train_legs_by_user_id CASCADE;
DROP FUNCTION IF EXISTS select_longest_delay_transport_user_train_legs_by_user_id CASCADE;
DROP FUNCTION IF EXISTS select_shortest_delay_transport_user_train_legs_by_user_id CASCADE;
DROP FUNCTION IF EXISTS select_transport_user_train_leg_stats_by_user_id CASCADE;
DROP FUNCTION IF EXISTS select_transport_user_train_legs_by_user_id_count CASCADE;
DROP FUNCTION IF EXISTS select_transport_user_train_legs_by_user_id_desc CASCADE;
DROP FUNCTION IF EXISTS select_transport_user_train_legs_by_user_id_asc CASCADE;
DROP FUNCTION IF EXISTS select_longest_transport_user_train_legs_by_user_id CASCADE;
DROP FUNCTION IF EXISTS select_shortest_transport_user_train_legs_by_user_id CASCADE;

CREATE FUNCTION select_longest_distance_transport_user_train_legs_by_user_id (
    p_user_id INTEGER_NOTNULL,
    p_start_datetime TIMESTAMP WITH TIME ZONE,
    p_end_datetime TIMESTAMP WITH TIME ZONE,
    p_rows_to_return INTEGER
)
RETURNS SETOF train_leg_summary
LANGUAGE sql
AS
$$
SELECT
    train_leg_id,
    board_station,
    board_datetime,
    alight_station,
    alight_datetime,
    operator,
    brand,
    distance,
    duration,
    delay
FROM (
    SELECT * FROM transport_user_train_leg_summary_view
    WHERE user_id = p_user_id
    AND (p_start_datetime IS NULL OR board_datetime >= p_start_datetime)
    AND (p_end_datetime IS NULL OR alight_datetime < p_end_datetime)
    ORDER BY
        transport_user_train_leg_summary_view.distance DESC,
        transport_user_train_leg_summary_view.board_datetime ASC
    LIMIT p_rows_to_return
);
$$;

CREATE FUNCTION select_shortest_distance_transport_user_train_legs_by_user_id (
    p_user_id INTEGER_NOTNULL,
    p_start_datetime TIMESTAMP WITH TIME ZONE,
    p_end_datetime TIMESTAMP WITH TIME ZONE,
    p_rows_to_return INTEGER
)
RETURNS SETOF train_leg_summary
LANGUAGE sql
AS
$$
SELECT
    train_leg_id,
    board_station,
    board_datetime,
    alight_station,
    alight_datetime,
    operator,
    brand,
    distance,
    duration,
    delay
FROM (
    SELECT * FROM transport_user_train_leg_summary_view
    WHERE user_id = p_user_id
    AND (p_start_datetime IS NULL OR board_datetime >= p_start_datetime)
    AND (p_end_datetime IS NULL OR alight_datetime < p_end_datetime)
    ORDER BY
        transport_user_train_leg_summary_view.distance ASC,
        transport_user_train_leg_summary_view.board_datetime ASC
    LIMIT p_rows_to_return
);
$$;

CREATE FUNCTION select_longest_duration_transport_user_train_legs_by_user_id (
    p_user_id INTEGER_NOTNULL,
    p_start_datetime TIMESTAMP WITH TIME ZONE,
    p_end_datetime TIMESTAMP WITH TIME ZONE,
    p_rows_to_return INTEGER
)
RETURNS SETOF train_leg_summary
LANGUAGE sql
AS
$$
SELECT
    train_leg_id,
    board_station,
    board_datetime,
    alight_station,
    alight_datetime,
    operator,
    brand,
    distance,
    duration,
    delay
FROM (
    SELECT * FROM transport_user_train_leg_summary_view
    WHERE user_id = p_user_id
    AND (p_start_datetime IS NULL OR board_datetime >= p_start_datetime)
    AND (p_end_datetime IS NULL OR alight_datetime < p_end_datetime)
    ORDER BY
        transport_user_train_leg_summary_view.duration DESC,
        transport_user_train_leg_summary_view.board_datetime ASC
    LIMIT p_rows_to_return
);
$$;

CREATE FUNCTION select_shortest_duration_transport_user_train_legs_by_user_id (
    p_user_id INTEGER_NOTNULL,
    p_start_datetime TIMESTAMP WITH TIME ZONE,
    p_end_datetime TIMESTAMP WITH TIME ZONE,
    p_rows_to_return INTEGER
)
RETURNS SETOF train_leg_summary
LANGUAGE sql
AS
$$
SELECT
    train_leg_id,
    board_station,
    board_datetime,
    alight_station,
    alight_datetime,
    operator,
    brand,
    distance,
    duration,
    delay
FROM (
    SELECT * FROM transport_user_train_leg_summary_view
    WHERE user_id = p_user_id
    AND (p_start_datetime IS NULL OR board_datetime >= p_start_datetime)
    AND (p_end_datetime IS NULL OR alight_datetime < p_end_datetime)
    ORDER BY
        transport_user_train_leg_summary_view.duration ASC,
        transport_user_train_leg_summary_view.board_datetime ASC
    LIMIT p_rows_to_return
);
$$;

CREATE FUNCTION select_longest_delay_transport_user_train_legs_by_user_id (
    p_user_id INTEGER_NOTNULL,
    p_start_datetime TIMESTAMP WITH TIME ZONE,
    p_end_datetime TIMESTAMP WITH TIME ZONE,
    p_rows_to_return INTEGER
)
RETURNS SETOF train_leg_summary
LANGUAGE sql
AS
$$
SELECT
    train_leg_id,
    board_station,
    board_datetime,
    alight_station,
    alight_datetime,
    operator,
    brand,
    distance,
    duration,
    delay
FROM (
    SELECT * FROM transport_user_train_leg_summary_view
    WHERE user_id = p_user_id
    AND (p_start_datetime IS NULL OR board_datetime >= p_start_datetime)
    AND (p_end_datetime IS NULL OR alight_datetime < p_end_datetime)
    ORDER BY
        transport_user_train_leg_summary_view.delay DESC,
        transport_user_train_leg_summary_view.board_datetime ASC
    LIMIT p_rows_to_return
);
$$;

CREATE FUNCTION select_shortest_delay_transport_user_train_legs_by_user_id (
    p_user_id INTEGER_NOTNULL,
    p_start_datetime TIMESTAMP WITH TIME ZONE,
    p_end_datetime TIMESTAMP WITH TIME ZONE,
    p_rows_to_return INTEGER
)
RETURNS SETOF train_leg_summary
LANGUAGE sql
AS
$$
SELECT
    train_leg_id,
    board_station,
    board_datetime,
    alight_station,
    alight_datetime,
    operator,
    brand,
    distance,
    duration,
    delay
FROM (
    SELECT * FROM transport_user_train_leg_summary_view
    WHERE user_id = p_user_id
    AND (p_start_datetime IS NULL OR board_datetime >= p_start_datetime)
    AND (p_end_datetime IS NULL OR alight_datetime < p_end_datetime)
    ORDER BY
        transport_user_train_leg_summary_view.delay ASC,
        transport_user_train_leg_summary_view.board_datetime ASC
    LIMIT p_rows_to_return
);
$$;

CREATE FUNCTION select_transport_user_train_leg_stats_by_user_id (
    p_user_id INTEGER_NOTNULL,
    p_start_datetime TIMESTAMP WITH TIME ZONE,
    p_end_datetime TIMESTAMP WITH TIME ZONE,
    p_rows_to_return INTEGER
)
RETURNS SETOF transport_user_train_leg_stats
LANGUAGE sql
AS
$$
WITH
transport_user_train_leg_longest_distance_view AS (
    SELECT
        ARRAY_AGG(
            (
                train_leg_id,
                board_station,
                board_datetime,
                alight_station,
                alight_datetime,
                operator,
                brand,
                distance,
                duration,
                delay
            )::train_leg_summary
        ) AS legs
    FROM (
        SELECT * FROM transport_user_train_leg_summary_view
        WHERE user_id = p_user_id
        AND (p_start_datetime IS NULL OR board_datetime >= p_start_datetime)
        AND (p_end_datetime IS NULL OR alight_datetime < p_end_datetime)
        ORDER BY transport_user_train_leg_summary_view.distance DESC
        LIMIT p_rows_to_return
    )
),
transport_user_train_leg_shortest_distance_view AS (
    SELECT
        ARRAY_AGG(
            (
                train_leg_id,
                board_station,
                board_datetime,
                alight_station,
                alight_datetime,
                operator,
                brand,
                distance,
                duration,
                delay
            )::train_leg_summary
        ) AS legs
    FROM (
        SELECT * FROM transport_user_train_leg_summary_view
        WHERE user_id = p_user_id
        AND (p_start_datetime IS NULL OR board_datetime >= p_start_datetime)
        AND (p_end_datetime IS NULL OR alight_datetime < p_end_datetime)
        ORDER BY transport_user_train_leg_summary_view.distance ASC
        LIMIT p_rows_to_return
    )
),
transport_user_train_leg_longest_duration_view AS (
    SELECT
        ARRAY_AGG(
            (
                train_leg_id,
                board_station,
                board_datetime,
                alight_station,
                alight_datetime,
                operator,
                brand,
                distance,
                duration,
                delay
            )::train_leg_summary
        ) AS legs
    FROM (
        SELECT * FROM transport_user_train_leg_summary_view
        WHERE user_id = p_user_id
        AND (p_start_datetime IS NULL OR board_datetime >= p_start_datetime)
        AND (p_end_datetime IS NULL OR alight_datetime < p_end_datetime)
        ORDER BY transport_user_train_leg_summary_view.duration DESC
        LIMIT p_rows_to_return
    )
),
transport_user_train_leg_shortest_duration_view AS (
    SELECT
        ARRAY_AGG(
            (
                train_leg_id,
                board_station,
                board_datetime,
                alight_station,
                alight_datetime,
                operator,
                brand,
                distance,
                duration,
                delay
            )::train_leg_summary
        ) AS legs
    FROM (
        SELECT * FROM transport_user_train_leg_summary_view
        WHERE user_id = p_user_id
        AND (p_start_datetime IS NULL OR board_datetime >= p_start_datetime)
        AND (p_end_datetime IS NULL OR alight_datetime < p_end_datetime)
        ORDER BY transport_user_train_leg_summary_view.duration ASC
        LIMIT p_rows_to_return
    )
),
transport_user_train_leg_longest_delay_view AS (
    SELECT
        ARRAY_AGG(
            (
                train_leg_id,
                board_station,
                board_datetime,
                alight_station,
                alight_datetime,
                operator,
                brand,
                distance,
                duration,
                delay
            )::train_leg_summary
        ) AS legs
    FROM (
        SELECT * FROM transport_user_train_leg_summary_view
        WHERE user_id = p_user_id
        AND (p_start_datetime IS NULL OR board_datetime >= p_start_datetime)
        AND (p_end_datetime IS NULL OR alight_datetime < p_end_datetime)
        ORDER BY transport_user_train_leg_summary_view.delay DESC
        LIMIT p_rows_to_return
    )
),
transport_user_train_leg_shortest_delay_view AS (
    SELECT
        ARRAY_AGG(
            (
                train_leg_id,
                board_station,
                board_datetime,
                alight_station,
                alight_datetime,
                operator,
                brand,
                distance,
                duration,
                delay
            )::train_leg_summary
        ) AS legs
    FROM (
        SELECT * FROM transport_user_train_leg_summary_view
        WHERE user_id = p_user_id
        AND (p_start_datetime IS NULL OR board_datetime >= p_start_datetime)
        AND (p_end_datetime IS NULL OR alight_datetime < p_end_datetime)
        ORDER BY transport_user_train_leg_summary_view.delay ASC
        LIMIT p_rows_to_return
    )
)
SELECT
    count,
    total_distance,
    longest_distance,
    longest_distance_leg.legs AS longest_distance_legs,
    shortest_distance,
    shortest_distance_leg.legs AS shortest_distance_legs,
    total_duration,
    longest_duration,
    longest_duration_leg.legs AS longest_duration_legs,
    shortest_duration,
    shortest_duration_leg.legs AS shortest_duration_legs,
    total_delay,
    longest_delay,
    longest_delay_leg.legs AS longest_delay_legs,
    shortest_delay,
    shortest_delay_leg.legs AS shortest_delay_legs
FROM (
    SELECT
        COUNT(*) AS count,
        SUM(distance) AS total_distance,
        MAX(distance) AS longest_distance,
        MIN(distance) AS shortest_distance,
        SUM(duration) AS total_duration,
        MAX(duration) AS longest_duration,
        MIN(duration) AS shortest_duration,
        SUM(delay) AS total_delay,
        MAX(delay) AS longest_delay,
        MIN(delay) AS shortest_delay
    FROM transport_user_train_leg_summary_view
    WHERE user_id = p_user_id
    AND (p_start_datetime IS NULL OR board_datetime >= p_start_datetime)
    AND (p_end_datetime IS NULL OR alight_datetime < p_end_datetime)
) train_leg_stat
CROSS JOIN transport_user_train_leg_longest_distance_view longest_distance_leg
CROSS JOIN transport_user_train_leg_shortest_distance_view shortest_distance_leg
CROSS JOIN transport_user_train_leg_longest_duration_view longest_duration_leg
CROSS JOIN transport_user_train_leg_shortest_duration_view shortest_duration_leg
CROSS JOIN transport_user_train_leg_longest_delay_view longest_delay_leg
CROSS JOIN transport_user_train_leg_shortest_delay_view shortest_delay_leg;
$$;

CREATE FUNCTION select_transport_user_train_legs_by_user_id_count (
    p_user_id INTEGER_NOTNULL,
    p_start_datetime TIMESTAMP WITH TIME ZONE,
    p_end_datetime TIMESTAMP WITH TIME ZONE
)
RETURNS SETOF count_result
LANGUAGE sql
AS
$$
SELECT COUNT(*)
FROM transport_user_train_leg_summary_view
WHERE user_id = p_user_id
AND (p_start_datetime IS NULL OR board_datetime >= p_start_datetime)
AND (p_end_datetime IS NULL OR alight_datetime < p_end_datetime);
$$;

CREATE FUNCTION select_transport_user_train_legs_by_user_id (
    p_user_id INTEGER_NOTNULL,
    p_rows_to_return INTEGER,
    p_first_row INTEGER,
    p_start_datetime TIMESTAMP WITH TIME ZONE,
    p_end_datetime TIMESTAMP WITH TIME ZONE,
    p_descending BOOLEAN_NOTNULL
)
RETURNS SETOF train_leg_summary
LANGUAGE sql
AS
$$
SELECT
    train_leg_id,
    board_station,
    board_datetime,
    alight_station,
    alight_datetime,
    operator,
    brand,
    distance,
    duration,
    delay
FROM (
    SELECT
        ROW_NUMBER() OVER (
            ORDER BY
                CASE WHEN p_descending THEN board_datetime END DESC,
                CASE WHEN NOT p_descending THEN board_datetime END ASC
        ) AS rownum,
        train_leg_id,
        board_station,
        board_datetime,
        alight_station,
        alight_datetime,
        operator,
        brand,
        distance,
        duration,
        delay
    FROM transport_user_train_leg_summary_view
    WHERE user_id = p_user_id
    AND (p_start_datetime IS NULL OR board_datetime >= p_start_datetime)
    AND (p_end_datetime IS NULL OR alight_datetime < p_end_datetime)
)
WHERE (p_first_row IS NULL OR rownum >= p_first_row + 1)
AND (
    (p_rows_to_return IS NULL OR p_first_row IS NULL)
    OR rownum <= p_first_row + p_rows_to_return
)
ORDER BY ;
    CASE WHEN p_descending THEN board_datetime END DESC,
    CASE WHEN NOT p_descending THEN board_datetime END ASC;
$$;

CREATE FUNCTION select_longest_transport_user_train_legs_by_user_id (
    p_user_id INTEGER_NOTNULL,
    p_start_datetime TIMESTAMP WITH TIME ZONE,
    p_end_datetime TIMESTAMP WITH TIME ZONE,
    p_rows_to_return INTEGER
)
RETURNS SETOF train_leg_summary
LANGUAGE sql
AS
$$
SELECT
    train_leg_id,
    board_station,
    board_datetime,
    alight_station,
    alight_datetime,
    operator,
    brand,
    distance,
    duration,
    delay
FROM transport_user_train_leg_summary_view
WHERE user_id = p_user_id
AND (p_start_datetime IS NULL OR board_datetime >= p_start_datetime)
AND (p_end_datetime IS NULL OR alight_datetime < p_end_datetime)
ORDER BY distance DESC
LIMIT p_rows_to_return;
$$;

CREATE FUNCTION select_shortest_transport_user_train_legs_by_user_id (
    p_user_id INTEGER_NOTNULL,
    p_start_datetime TIMESTAMP WITH TIME ZONE,
    p_end_datetime TIMESTAMP WITH TIME ZONE,
    p_rows_to_return INTEGER
)
RETURNS SETOF train_leg_summary
LANGUAGE sql
AS
$$
SELECT
    train_leg_id,
    board_station,
    board_datetime,
    alight_station,
    alight_datetime,
    operator,
    brand,
    distance,
    duration,
    delay
FROM transport_user_train_leg_summary_view
WHERE user_id = p_user_id
AND (p_start_datetime IS NULL OR board_datetime >= p_start_datetime)
AND (p_end_datetime IS NULL OR alight_datetime < p_end_datetime)
ORDER BY distance ASC
LIMIT p_rows_to_return;
$$;