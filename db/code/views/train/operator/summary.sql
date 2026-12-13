DROP VIEW IF EXISTS train_operator_summary_view CASCADE;

CREATE OR REPLACE VIEW train_operator_summary_view
AS
SELECT
    train_operator.train_operator_id,
    train_operator.operator_code AS code,
    train_operator.operator_name AS name,
    train_operator.operation_range,
    FALSE as is_brand,
    CASE
        WHEN train_operator_brand_count.count IS NULL THEN FALSE
        ELSE train_operator_brand_count.count > 0
    END AS has_brands
FROM train_operator
LEFT JOIN (
    SELECT
        train_operator_id,
        COUNT(*)
    FROM train_brand
    GROUP BY train_operator_id
) train_operator_brand_count
ON train_operator.train_operator_id
    = train_operator_brand_count.train_operator_id
UNION
SELECT
    train_brand_id AS train_operator_id,
    brand_code AS code,
    brand_name AS name,
    operation_range,
    TRUE as is_brand,
    FALSE AS has_brands
FROM train_brand
INNER JOIN train_operator
ON train_brand.train_operator_id = train_operator.train_operator_id;