DROP VIEW IF EXISTS transport_user_train_operator_details_view CASCADE;

CREATE OR REPLACE VIEW transport_user_train_operator_details_view AS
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
    legs,
    brands
FROM (
    SELECT
        transport_user_train_leg_summary_view.user_id,
        (transport_user_train_leg_summary_view.operator).train_operator_id,
        (transport_user_train_leg_summary_view.operator).code,
        (transport_user_train_leg_summary_view.operator).name,
        FALSE AS is_brand,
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
        ) AS legs,
        brands
    FROM transport_user_train_leg_summary_view
    LEFT JOIN (
        SELECT
            train_operator_id,
            ARRAY_AGG(
                (
                    train_brand_id,
                    brand_code,
                    brand_name
                )::train_brand_reference
            ) AS brands
        FROM train_brand
        GROUP BY train_operator_id
    ) train_operator_brand
    ON (transport_user_train_leg_summary_view.operator).train_operator_id
     = train_operator_brand.train_operator_id
    GROUP BY
        transport_user_train_leg_summary_view.user_id,
        transport_user_train_leg_summary_view.operator,
        train_operator_brand.brands
)
UNION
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
    legs,
    ARRAY[]::train_brand_reference[] AS brands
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
        ) AS legs
    FROM transport_user_train_leg_summary_view
    WHERE transport_user_train_leg_summary_view.brand IS NOT NULL
    GROUP BY
        transport_user_train_leg_summary_view.user_id,
        transport_user_train_leg_summary_view.brand
);

