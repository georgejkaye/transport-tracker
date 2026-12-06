DROP VIEW IF EXISTS transport_user_train_operator_summary_view CASCADE;

CREATE OR REPLACE VIEW transport_user_train_operator_summary_view AS
SELECT
    transport_user_train_operator_stat.user_id,
    train_operator_summary_view.train_operator_id,
    train_operator_summary_view.code,
    train_operator_summary_view.name,
    train_operator_summary_view.operation_range,
    train_operator_summary_view.is_brand,
    train_operator_summary_view.has_brands,
    transport_user_train_operator_stat.count,
    transport_user_train_operator_stat.duration,
    transport_user_train_operator_stat.distance,
    transport_user_train_operator_stat.delay
FROM (
    SELECT
        user_id,
        train_operator_id,
        is_brand,
        COUNT(*) AS count,
        SUM(duration) AS duration,
        SUM(distance) AS distance,
        SUM(delay) AS delay
    FROM (
        SELECT
            (operator).train_operator_id,
            FALSE AS is_brand,
            user_id,
            distance,
            duration,
            delay
        FROM transport_user_train_leg_summary_view
        UNION
        SELECT
            (brand).train_brand_id AS train_operator_id,
            TRUE AS is_brand,
            user_id,
            distance,
            duration,
            delay
        FROM transport_user_train_leg_summary_view
        WHERE brand IS NOT NULL
    )
    GROUP BY user_id, train_operator_id, is_brand
) transport_user_train_operator_stat
INNER JOIN train_operator_summary_view
ON transport_user_train_operator_stat.train_operator_id
    = train_operator_summary_view.train_operator_id
AND transport_user_train_operator_stat.is_brand
    = train_operator_summary_view.is_brand;