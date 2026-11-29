DROP FUNCTION IF EXISTS select_transport_user_train_operator_by_user_id;
DROP FUNCTION IF EXISTS select_transport_user_train_operator_by_user_id_and_operator_id;
DROP FUNCTION IF EXISTS select_transport_user_train_brand_by_user_id_and_brand_id;

CREATE FUNCTION select_transport_user_train_operator_by_user_id (
    p_user_id INTEGER_NOTNULL,
    p_by_brands BOOLEAN_NOTNULL,
    p_start_date TIMESTAMP WITH TIME ZONE,
    p_end_date TIMESTAMP WITH TIME ZONE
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
        user_id,
        train_operator_id,
        code,
        name,
        FALSE as is_brand,
        count,
        duration,
        distance,
        delay,
        operator_brands
    FROM (
        SELECT
            transport_user_train_leg_details_view.user_id,
            (transport_user_train_leg_details_view.operator).train_operator_id,
            (transport_user_train_leg_details_view.operator).code,
            (transport_user_train_leg_details_view.operator).name,
            FALSE AS is_brand,
            COUNT(*) AS count,
            SUM(
                COALESCE(transport_user_train_leg_details_view.duration, INTERVAL '0 days')
            ) AS duration,
            SUM(
                COALESCE(transport_user_train_leg_details_view.distance, 0)
            ) AS distance,
            SUM(
                COALESCE(transport_user_train_leg_details_view.delay, 0)
            ) AS delay,
            operator_brands
        FROM transport_user_train_leg_details_view
        LEFT JOIN (
            SELECT
                train_operator_id,
                ARRAY_AGG(
                    (
                        train_brand_id,
                        brand_code,
                        brand_name
                    )::train_operator_summary
                ) AS operator_brands
            FROM train_brand
            GROUP BY train_operator_id
        ) train_operator_brand
        ON (transport_user_train_leg_details_view.operator).train_operator_id
        = train_operator_brand.train_operator_id
        WHERE (
            p_start_date IS NULL
            OR transport_user_train_leg_details_view.start_datetime >= p_start_date
        )
        AND (
            p_end_date IS NULL
            OR transport_user_train_leg_details_view.start_datetime < p_end_date
        )
        GROUP BY
            transport_user_train_leg_details_view.user_id,
            transport_user_train_leg_details_view.operator,
            train_operator_brand.operator_brands
    )
    UNION (
        SELECT
            user_id,
            train_brand_id AS train_operator_id,
            code,
            name,
            TRUE as is_brand,
            count,
            duration,
            distance,
            delay,
            ARRAY[]::train_operator_summary[] AS operator_brands
        FROM (
            SELECT
                transport_user_train_leg_details_view.user_id,
                (transport_user_train_leg_details_view.brand).train_brand_id,
                (transport_user_train_leg_details_view.brand).code,
                (transport_user_train_leg_details_view.brand).name,
                COUNT(*) AS count,
                SUM(
                    COALESCE(transport_user_train_leg_details_view.duration, INTERVAL '0 days')
                ) AS duration,
                SUM(
                    COALESCE(transport_user_train_leg_details_view.distance, 0)
                ) AS distance,
                SUM(
                    COALESCE(transport_user_train_leg_details_view.delay, 0)
                ) AS delay
            FROM transport_user_train_leg_details_view
            WHERE transport_user_train_leg_details_view.brand IS NOT NULL
            AND (
                p_start_date IS NULL
                OR transport_user_train_leg_details_view.start_datetime >= p_start_date
            )
            AND (
                p_end_date IS NULL
                OR transport_user_train_leg_details_view.start_datetime < p_end_date
            )
            GROUP BY
                transport_user_train_leg_details_view.user_id,
                transport_user_train_leg_details_view.brand
        )
    )
) transport_user_train_operator_brand
WHERE user_id = p_user_id
AND (
    (p_by_brands AND (is_brand OR operator_brands IS NULL))
    OR (NOT p_by_brands AND (NOT is_brand))
)
ORDER BY transport_user_train_operator_brand.name ASC;
$$;

CREATE FUNCTION select_top_transport_user_train_operators_by_user_id (
    p_user_id INTEGER_NOTNULL,
    p_by_brands BOOLEAN_NOTNULL,
    p_start_date TIMESTAMP WITH TIME ZONE,
    p_end_date TIMESTAMP WITH TIME ZONE,
    p_rows_to_return INTEGER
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
        user_id,
        train_operator_id,
        code,
        name,
        FALSE as is_brand,
        count,
        duration,
        distance,
        delay,
        operator_brands
    FROM (
        SELECT
            transport_user_train_leg_details_view.user_id,
            (transport_user_train_leg_details_view.operator).train_operator_id,
            (transport_user_train_leg_details_view.operator).code,
            (transport_user_train_leg_details_view.operator).name,
            FALSE AS is_brand,
            COUNT(*) AS count,
            SUM(
                COALESCE(
                    transport_user_train_leg_details_view.duration,
                    INTERVAL '0 days'
                )
            ) AS duration,
            SUM(
                COALESCE(transport_user_train_leg_details_view.distance, 0)
            ) AS distance,
            SUM(
                COALESCE(transport_user_train_leg_details_view.delay, 0)
            ) AS delay,
            operator_brands
        FROM transport_user_train_leg_details_view
        LEFT JOIN (
            SELECT
                train_operator_id,
                ARRAY_AGG(
                    (
                        train_brand_id,
                        brand_code,
                        brand_name
                    )::train_operator_summary
                ) AS operator_brands
            FROM train_brand
            GROUP BY train_operator_id
        ) train_operator_brand
        ON (transport_user_train_leg_details_view.operator).train_operator_id
        = train_operator_brand.train_operator_id
        WHERE (
            p_start_date IS NULL
            OR transport_user_train_leg_details_view.start_datetime >= p_start_date
        )
        AND (
            p_end_date IS NULL
            OR transport_user_train_leg_details_view.start_datetime < p_end_date
        )
        GROUP BY
            transport_user_train_leg_details_view.user_id,
            transport_user_train_leg_details_view.operator,
            train_operator_brand.operator_brands
    )
    UNION (
        SELECT
            user_id,
            train_brand_id AS train_operator_id,
            code,
            name,
            TRUE as is_brand,
            count,
            duration,
            distance,
            delay,
            ARRAY[]::train_operator_summary[] AS operator_brands
        FROM (
            SELECT
                transport_user_train_leg_details_view.user_id,
                (transport_user_train_leg_details_view.brand).train_brand_id,
                (transport_user_train_leg_details_view.brand).code,
                (transport_user_train_leg_details_view.brand).name,
                COUNT(*) AS count,
                SUM(
                    COALESCE(transport_user_train_leg_details_view.duration, INTERVAL '0 days')
                ) AS duration,
                SUM(
                    COALESCE(transport_user_train_leg_details_view.distance, 0)
                ) AS distance,
                SUM(
                    COALESCE(transport_user_train_leg_details_view.delay, 0)
                ) AS delay
            FROM transport_user_train_leg_details_view
            WHERE transport_user_train_leg_details_view.brand IS NOT NULL
            AND (
                p_start_date IS NULL
                OR transport_user_train_leg_details_view.start_datetime >= p_start_date
            )
            AND (
                p_end_date IS NULL
                OR transport_user_train_leg_details_view.start_datetime < p_end_date
            )
            GROUP BY
                transport_user_train_leg_details_view.user_id,
                transport_user_train_leg_details_view.brand
        )
    )
) transport_user_train_operator_brand
WHERE user_id = p_user_id
AND (
    (p_by_brands AND (is_brand OR operator_brands IS NULL))
    OR (NOT p_by_brands AND (NOT is_brand))
)
ORDER BY
    transport_user_train_operator_brand.count DESC,
    transport_user_train_operator_brand.distance DESC,
    transport_user_train_operator_brand.duration DESC
LIMIT p_rows_to_return;
$$;

-- CREATE FUNCTION select_transport_user_train_operator_stats_by_user_id (
--     p_user_id INTEGER_NOTNULL,
--     p_by_brands BOOLEAN_NOTNULL,
--     p_start_date TIMESTAMP WITH TIME ZONE,
--     p_end_date TIMESTAMP WITH TIME ZONE
-- )
-- RETURNS SETOF transport_user_train_operator_stats
-- LANGUAGE sql
-- AS
-- $$
-- SELECT
--     COUNT(*) AS count
-- FROM (
--     SELECT
--         user_id,
--         operator_id,
--         code,
--         name,
--         FALSE as is_brand,
--         count,
--         duration,
--         distance,
--         delay,
--         operator_brands
--     FROM (
--         SELECT
--             transport_user_train_leg_details_view.user_id,
--             (transport_user_train_leg_details_view.operator).train_operator_id,
--             (transport_user_train_leg_details_view.operator).code,
--             (transport_user_train_leg_details_view.operator).name,
--             FALSE AS is_brand,
--             COUNT(*) AS count,
--             SUM(
--                 COALESCE(transport_user_train_leg_details_view.duration, INTERVAL '0 days')
--             ) AS duration,
--             SUM(
--                 COALESCE(transport_user_train_leg_details_view.distance, 0)
--             ) AS distance,
--             SUM(
--                 COALESCE(transport_user_train_leg_details_view.delay, 0)
--             ) AS delay,
--             operator_brands
--         FROM transport_user_train_leg_details_view
--         LEFT JOIN (
--             SELECT
--                 train_operator_id,
--                 ARRAY_AGG(
--                     (
--                         train_brand_id,
--                         brand_code,
--                         brand_name
--                     )::train_operator_summary
--                 ) AS operator_brands
--             FROM train_brand
--             GROUP BY train_operator_id
--         ) train_operator_brand
--         ON (transport_user_train_leg_details_view.operator).train_operator_id
--         = train_operator_brand.train_operator_id
--         WHERE (
--             p_start_date IS NULL
--             OR transport_user_train_leg_details_view.start_datetime >= p_start_date
--         )
--         AND (
--             p_end_date IS NULL
--             OR transport_user_train_leg_details_view.start_datetime < p_end_date
--         )
--         GROUP BY
--             transport_user_train_leg_details_view.user_id,
--             transport_user_train_leg_details_view.operator,
--             train_operator_brand.operator_brands
--     )
--     UNION (
--         SELECT
--             user_id,
--             operator_id,
--             code,
--             name,
--             TRUE as is_brand,
--             count,
--             duration,
--             distance,
--             delay,
--             ARRAY[]::train_operator_summary[] AS operator_brands
--         FROM (
--             SELECT
--                 transport_user_train_leg_details_view.user_id,
--                 (transport_user_train_leg_details_view.brand).train_operator_id,
--                 (transport_user_train_leg_details_view.brand).code,
--                 (transport_user_train_leg_details_view.brand).name,
--                 COUNT(*) AS count,
--                 SUM(
--                     COALESCE(transport_user_train_leg_details_view.duration, INTERVAL '0 days')
--                 ) AS duration,
--                 SUM(
--                     COALESCE(transport_user_train_leg_details_view.distance, 0)
--                 ) AS distance,
--                 SUM(
--                     COALESCE(transport_user_train_leg_details_view.delay, 0)
--                 ) AS delay
--             FROM transport_user_train_leg_details_view
--             WHERE transport_user_train_leg_details_view.brand IS NOT NULL
--             AND (
--                 p_start_date IS NULL
--                 OR transport_user_train_leg_details_view.start_datetime >= p_start_date
--             )
--             AND (
--                 p_end_date IS NULL
--                 OR transport_user_train_leg_details_view.start_datetime < p_end_date
--             )
--             GROUP BY
--                 transport_user_train_leg_details_view.user_id,
--                 transport_user_train_leg_details_view.brand
--         )
--     )
-- ) transport_user_train_operator_brand
-- WHERE user_id = p_user_id
-- AND (
--     (p_by_brands AND (is_brand OR operator_brands IS NULL))
--     OR (NOT p_by_brands AND (NOT is_brand))
-- );
-- $$;

CREATE FUNCTION select_transport_user_train_operator_by_user_id_and_operator_id (
    p_user_id INTEGER_NOTNULL,
    p_operator_id INTEGER_NOTNULL,
    p_start_date TIMESTAMP WITH TIME ZONE,
    p_end_date TIMESTAMP WITH TIME ZONE
)
RETURNS SETOF transport_user_train_operator_details
LANGUAGE sql
AS
$$
SELECT
    train_operator_id,
    code,
    name,
    count,
    duration,
    distance,
    delay,
    operator_legs
FROM (
    SELECT
        transport_user_train_leg_details_view.user_id,
        (transport_user_train_leg_details_view.operator).train_operator_id,
        (transport_user_train_leg_details_view.operator).code,
        (transport_user_train_leg_details_view.operator).name,
        COUNT(*) AS count,
        SUM(
            COALESCE(transport_user_train_leg_details_view.duration, INTERVAL '0 days')
        ) AS duration,
        SUM(
            COALESCE(transport_user_train_leg_details_view.distance, 0)
        ) AS distance,
        SUM(
            COALESCE(transport_user_train_leg_details_view.delay, 0)
        ) AS delay,
        ARRAY_AGG(
            (
                transport_user_train_leg_details_view.train_leg_id,
                transport_user_train_leg_details_view.board_station,
                transport_user_train_leg_details_view.alight_station,
                transport_user_train_leg_details_view.start_datetime,
                transport_user_train_leg_details_view.distance,
                transport_user_train_leg_details_view.duration,
                transport_user_train_leg_details_view.delay
            )::train_leg_summary
        ) AS operator_legs,
        operator_brands
    FROM transport_user_train_leg_details_view
    LEFT JOIN (
        SELECT
            train_operator_id,
            ARRAY_AGG(
                (
                    train_brand_id,
                    brand_code,
                    brand_name
                )::train_operator_summary
            ) AS operator_brands
        FROM train_brand
        GROUP BY train_operator_id
    ) train_operator_brand
    ON (transport_user_train_leg_details_view.operator).train_operator_id
    = train_operator_brand.train_operator_id
    WHERE (
        p_start_date IS NULL
        OR transport_user_train_leg_details_view.start_datetime >= p_start_date
    )
    AND (
        p_end_date IS NULL
        OR transport_user_train_leg_details_view.start_datetime < p_end_date
    )
    GROUP BY
        transport_user_train_leg_details_view.user_id,
        transport_user_train_leg_details_view.operator,
        train_operator_brand.operator_brands
)
WHERE user_id = p_user_id
AND train_operator_id = p_operator_id
ORDER BY name ASC;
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
        transport_user_train_leg_details_view.user_id,
        (transport_user_train_leg_details_view.brand).train_brand_id,
        (transport_user_train_leg_details_view.brand).code,
        (transport_user_train_leg_details_view.brand).name,
        COUNT(*) AS count,
        SUM(
            COALESCE(transport_user_train_leg_details_view.duration, INTERVAL '0 days')
        ) AS duration,
        SUM(
            COALESCE(transport_user_train_leg_details_view.distance, 0)
        ) AS distance,
        SUM(
            COALESCE(transport_user_train_leg_details_view.delay, 0)
        ) AS delay,
        ARRAY_AGG(
            (
                transport_user_train_leg_details_view.train_leg_id,
                transport_user_train_leg_details_view.board_station,
                transport_user_train_leg_details_view.alight_station,
                transport_user_train_leg_details_view.start_datetime,
                transport_user_train_leg_details_view.distance,
                transport_user_train_leg_details_view.duration,
                transport_user_train_leg_details_view.delay
            )::train_leg_summary
        ) AS operator_legs
    FROM transport_user_train_leg_details_view
    WHERE transport_user_train_leg_details_view.brand IS NOT NULL
    AND (
        p_start_date IS NULL
        OR transport_user_train_leg_details_view.start_datetime >= p_start_date
    )
    AND (
        p_end_date IS NULL
        OR transport_user_train_leg_details_view.start_datetime < p_end_date
    )
    GROUP BY
        transport_user_train_leg_details_view.user_id,
        transport_user_train_leg_details_view.brand
)
WHERE user_id = p_user_id
AND train_brand_id = p_brand_id
ORDER BY name ASC;
$$;