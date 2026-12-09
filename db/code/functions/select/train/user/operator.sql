DROP FUNCTION IF EXISTS select_transport_user_train_operator_count;
DROP FUNCTION IF EXISTS select_transport_user_train_operator_by_user_id_order_count;
DROP FUNCTION IF EXISTS select_transport_user_train_operator_by_user_id_and_operator_id;
DROP FUNCTION IF EXISTS select_transport_user_train_brand_by_user_id_and_brand_id;

CREATE OR REPLACE FUNCTION select_transport_user_train_operator_count (
    p_user_id INTEGER_NOTNULL,
    p_by_brands BOOLEAN_NOTNULL,
    p_start_datetime TIMESTAMP WITH TIME ZONE,
    p_end_datetime TIMESTAMP WITH TIME ZONE
)
RETURNS SETOF count_result
LANGUAGE sql
AS
$$
SELECT COUNT(*)
FROM (
    SELECT DISTINCT
        CASE
            WHEN p_by_brands
            THEN COALESCE(
                'b' || (brand).train_brand_id,
                'o' || (operator).train_operator_id
            )
            ELSE 'o' || (operator).train_operator_id
        END
    FROM transport_user_train_leg_summary_view
    WHERE user_id = p_user_id
    AND (p_start_datetime IS NULL OR p_start_datetime <= board_datetime)
    AND (p_end_datetime IS NULL OR p_end_datetime > alight_datetime)
);
$$;

CREATE OR REPLACE FUNCTION select_transport_user_train_operator_by_user_id_order_count (
    p_user_id INTEGER_NOTNULL,
    p_by_brands BOOLEAN_NOTNULL,
    p_start_date TIMESTAMP WITH TIME ZONE,
    p_end_date TIMESTAMP WITH TIME ZONE,
    p_rows_to_return INTEGER,
    p_first_row INTEGER,
    p_descending BOOLEAN_NOTNULL
)
RETURNS SETOF transport_user_train_operator_summary
LANGUAGE sql
AS
$$
SELECT
    train_operator_id,
    code,
    name,
    is_brand,
    count,
    duration,
    distance,
    delay
FROM (
    SELECT
        ROW_NUMBER() OVER (
            ORDER BY
                CASE WHEN p_descending THEN count END DESC,
                CASE WHEN NOT p_descending THEN count END ASC
        ) AS rownum,
        train_operator_id,
        code,
        name,
        is_brand,
        count,
        duration,
        distance,
        delay
    FROM transport_user_train_operator_summary_view
    WHERE user_id = p_user_id
    AND (
        (p_by_brands AND (is_brand OR NOT has_brands))
        OR (NOT p_by_brands AND (NOT is_brand))
    )
)
WHERE (p_first_row IS NULL OR rownum >= p_first_row)
AND (
    (p_rows_to_return IS NULL OR p_first_row IS NULL)
    OR (rownum < p_first_row + p_rows_to_return)
)
ORDER BY
    CASE WHEN p_descending THEN count END DESC,
    CASE WHEN NOT p_descending THEN count END ASC;
$$;


CREATE FUNCTION select_transport_user_train_operator_by_user_id_and_operator_id (
    p_user_id INTEGER_NOTNULL,
    p_operator_id INTEGER_NOTNULL,
    p_start_date TIMESTAMP WITH TIME ZONE,
    p_end_date TIMESTAMP WITH TIME ZONE,
    p_rows_to_return INTEGER,
    p_first_row INTEGER,
    p_descending BOOLEAN_NOTNULL
)
RETURNS SETOF transport_user_train_operator_details
LANGUAGE sql
AS
$$
WITH ranked_operator_legs AS (
    SELECT
        transport_user_train_leg_summary_view.user_id,
        (transport_user_train_leg_summary_view.operator).train_operator_id
            AS train_operator_id,
        (transport_user_train_leg_summary_view.operator).code AS code,
        (transport_user_train_leg_summary_view.operator).name AS name,
        transport_user_train_leg_summary_view.train_leg_id,
        transport_user_train_leg_summary_view.board_station,
        transport_user_train_leg_summary_view.board_datetime,
        transport_user_train_leg_summary_view.alight_station,
        transport_user_train_leg_summary_view.alight_datetime,
        transport_user_train_leg_summary_view.distance,
        transport_user_train_leg_summary_view.duration,
        transport_user_train_leg_summary_view.delay,
        ROW_NUMBER() OVER (
            ORDER BY
                CASE
                    WHEN p_descending
                    THEN transport_user_train_leg_summary_view.board_datetime
                END DESC,
                CASE
                    WHEN NOT p_descending
                    THEN transport_user_train_leg_summary_view.board_datetime
                END ASC,
                CASE
                    WHEN p_descending
                    THEN transport_user_train_leg_summary_view.train_leg_id
                END DESC,
                CASE
                    WHEN NOT p_descending
                    THEN transport_user_train_leg_summary_view.train_leg_id
                END ASC
        ) AS rownum
    FROM transport_user_train_leg_summary_view
    WHERE transport_user_train_leg_summary_view.user_id = p_user_id
    AND (
        p_start_date IS NULL
        OR transport_user_train_leg_summary_view.board_datetime >= p_start_date
    )
    AND (
        p_end_date IS NULL
        OR transport_user_train_leg_summary_view.board_datetime < p_end_date
    )
    AND (
        transport_user_train_leg_summary_view.operator
    ).train_operator_id = p_operator_id
)
SELECT
    train_operator_id,
    code,
    name,
    COUNT(*) AS count,
    SUM(COALESCE(duration, INTERVAL '0 days')) AS duration,
    SUM(COALESCE(distance, 0)) AS distance,
    SUM(COALESCE(delay, 0)) AS delay,
    ARRAY_AGG(
        (
            train_leg_id,
            board_station,
            board_datetime,
            alight_station,
            alight_datetime,
            distance,
            duration,
            delay
        )::transport_user_train_operator_leg_summary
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
GROUP BY train_operator_id, code, name;
$$;

CREATE FUNCTION select_transport_user_train_brand_by_user_id_and_brand_id (
    p_user_id INTEGER_NOTNULL,
    p_brand_id INTEGER_NOTNULL,
    p_start_date TIMESTAMP WITH TIME ZONE,
    p_end_date TIMESTAMP WITH TIME ZONE
)
RETURNS SETOF transport_user_train_brand_details
LANGUAGE sql
AS
$$
SELECT
    train_brand_id,
    code,
    name,
    count,
    duration,
    distance,
    delay,
    operator_legs
FROM (
    SELECT
        transport_user_train_leg_summary_view.user_id,
        (transport_user_train_leg_summary_view.brand).train_brand_id,
        (transport_user_train_leg_summary_view.brand).code,
        (transport_user_train_leg_summary_view.brand).name,
        COUNT(*) AS count,
        SUM(
            COALESCE(transport_user_train_leg_summary_view.duration, INTERVAL '0 days')
        ) AS duration,
        SUM(
            COALESCE(transport_user_train_leg_summary_view.distance, 0)
        ) AS distance,
        SUM(
            COALESCE(transport_user_train_leg_summary_view.delay, 0)
        ) AS delay,
        ARRAY_AGG(
            (
                transport_user_train_leg_summary_view.train_leg_id,
                transport_user_train_leg_summary_view.board_station,
                transport_user_train_leg_summary_view.board_datetime,
                transport_user_train_leg_summary_view.alight_station,
                transport_user_train_leg_summary_view.alight_datetime,
                transport_user_train_leg_summary_view.distance,
                transport_user_train_leg_summary_view.duration,
                transport_user_train_leg_summary_view.delay
            )::transport_user_train_operator_leg_summary
        ) AS operator_legs
    FROM transport_user_train_leg_summary_view
    WHERE transport_user_train_leg_summary_view.brand IS NOT NULL
    AND (
        p_start_date IS NULL
        OR transport_user_train_leg_summary_view.board_datetime >= p_start_date
    )
    AND (
        p_end_date IS NULL
        OR transport_user_train_leg_summary_view.board_datetime < p_end_date
    )
    GROUP BY
        transport_user_train_leg_summary_view.user_id,
        transport_user_train_leg_summary_view.brand
)
WHERE user_id = p_user_id
AND train_brand_id = p_brand_id
ORDER BY name ASC;
$$;