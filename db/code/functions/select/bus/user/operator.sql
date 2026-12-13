DROP FUNCTION IF EXISTS select_transport_user_bus_operator_count;
DROP FUNCTION IF EXISTS select_transport_user_bus_operator_by_user_id_order_count;
DROP FUNCTION IF EXISTS select_transport_user_bus_operator_by_user_id_and_operator_id;

CREATE FUNCTION select_transport_user_bus_operator_count (
    p_user_id INTEGER_NOTNULL,
    p_start_datetime TIMESTAMP WITH TIME ZONE,
    p_end_datetime TIMESTAMP WITH TIME ZONE
)
RETURNS SETOF count_result
LANGUAGE sql
AS
$$
SELECT COUNT(DISTINCT (operator).bus_operator_id)
FROM transport_user_bus_leg_summary_view
WHERE user_id = p_user_id
AND (p_start_datetime IS NULL OR board_datetime >= p_start_datetime)
AND (p_end_datetime IS NULL OR board_datetime < p_end_datetime);
$$;

CREATE FUNCTION select_transport_user_bus_operator_by_user_id_order_count (
    p_user_id INTEGER_NOTNULL,
    p_start_datetime TIMESTAMP WITH TIME ZONE,
    p_end_datetime TIMESTAMP WITH TIME ZONE,
    p_rows_to_return INTEGER,
    p_first_row INTEGER,
    p_descending BOOLEAN_NOTNULL
)
RETURNS SETOF transport_user_bus_operator_summary
LANGUAGE sql
AS
$$
WITH operators AS (
    SELECT
        (operator).bus_operator_id AS bus_operator_id,
        (operator).name AS name,
        (operator).national_operator_code AS national_operator_code,
        COUNT(*) AS count,
        SUM(COALESCE(duration, INTERVAL '0 days')) AS duration
    FROM transport_user_bus_leg_summary_view
    WHERE user_id = p_user_id
    AND (p_start_datetime IS NULL OR board_datetime >= p_start_datetime)
    AND (p_end_datetime IS NULL OR board_datetime < p_end_datetime)
    GROUP BY
        (operator).bus_operator_id,
        (operator).name,
        (operator).national_operator_code
),
ranked_operators AS (
    SELECT
        ROW_NUMBER() OVER (
            ORDER BY
                CASE WHEN p_descending THEN count END DESC,
                CASE WHEN NOT p_descending THEN count END ASC,
                bus_operator_id ASC
        ) AS rownum,
        bus_operator_id,
        name,
        national_operator_code,
        count,
        duration
    FROM operators
)
SELECT
    bus_operator_id,
    name,
    national_operator_code,
    count,
    duration
FROM ranked_operators
WHERE (p_first_row IS NULL OR rownum >= p_first_row)
AND (
    p_rows_to_return IS NULL
    OR p_first_row IS NULL
    OR rownum < p_first_row + p_rows_to_return
)
ORDER BY
    CASE WHEN p_descending THEN count END DESC,
    CASE WHEN NOT p_descending THEN count END ASC,
    bus_operator_id ASC;
$$;

CREATE FUNCTION select_transport_user_bus_operator_by_user_id_and_operator_id (
    p_user_id INTEGER_NOTNULL,
    p_operator_id INTEGER_NOTNULL,
    p_start_datetime TIMESTAMP WITH TIME ZONE,
    p_end_datetime TIMESTAMP WITH TIME ZONE,
    p_rows_to_return INTEGER,
    p_first_row INTEGER,
    p_descending BOOLEAN_NOTNULL
)
RETURNS SETOF transport_user_bus_operator_details
LANGUAGE sql
AS
$$
WITH ranked_operator_legs AS (
    SELECT
        (operator).bus_operator_id AS bus_operator_id,
        (operator).name AS name,
        (operator).national_operator_code AS national_operator_code,
        bus_leg_id,
        services,
        board_datetime,
        alight_datetime,
        board_stop,
        alight_stop,
        duration,
        ROW_NUMBER() OVER (
            ORDER BY
                CASE WHEN p_descending THEN board_datetime END DESC,
                CASE WHEN NOT p_descending THEN board_datetime END ASC,
                CASE WHEN p_descending THEN bus_leg_id END DESC,
                CASE WHEN NOT p_descending THEN bus_leg_id END ASC
        ) AS rownum
    FROM transport_user_bus_leg_summary_view
    WHERE user_id = p_user_id
    AND (p_start_datetime IS NULL OR board_datetime >= p_start_datetime)
    AND (p_end_datetime IS NULL OR board_datetime < p_end_datetime)
    AND (operator).bus_operator_id = p_operator_id
)
SELECT
    bus_operator_id,
    name,
    national_operator_code,
    COUNT(*) AS count,
    SUM(COALESCE(duration, INTERVAL '0 days')) AS duration,
    ARRAY_AGG(
        (
            bus_leg_id,
            services,
            board_datetime,
            alight_datetime,
            board_stop,
            alight_stop,
            duration
        )::transport_user_bus_operator_leg_summary
        ORDER BY rownum
    ) FILTER (
        WHERE (p_first_row IS NULL OR rownum >= p_first_row)
        AND (
            p_rows_to_return IS NULL
            OR p_first_row IS NULL
            OR rownum < p_first_row + p_rows_to_return
        )
    ) AS legs
FROM ranked_operator_legs
GROUP BY bus_operator_id, name, national_operator_code;
$$;
