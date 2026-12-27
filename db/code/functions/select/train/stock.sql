DROP FUNCTION IF EXISTS select_train_operator_stock;

CREATE OR REPLACE FUNCTION select_train_operator_stock (
    p_operator_id INTEGER_NOTNULL,
    p_brand_id INTEGER,
    p_run_date TIMESTAMP_NOTNULL
)
RETURNS SETOF train_class_with_subclasses_summary
LANGUAGE sql
STABLE
AS
$$
WITH active_vehicles AS (
    SELECT
        tv.train_class_id,
        tv.train_subclass_id,
        tv.cars
    FROM train_vehicle_operator tvo
    INNER JOIN train_operator op
        ON tvo.train_operator_id = op.train_operator_id
    INNER JOIN train_vehicle tv
        ON tvo.train_vehicle_id = tv.train_vehicle_id
    WHERE tvo.train_operator_id = p_operator_id
      AND (p_brand_id IS NULL OR tvo.train_brand_id = p_brand_id)
      AND op.operation_range @> p_run_date::date
      AND tvo.dates @> p_run_date::date
),
subclass_summaries AS (
    SELECT
        av.train_class_id,
        ts.subclass_no,
        (
            ts.subclass_no,
            ts.name,
            ARRAY_AGG(DISTINCT av.cars ORDER BY av.cars)
        )::train_optional_subclass_summary AS stock_subclass
    FROM active_vehicles av
    LEFT JOIN train_subclass ts
        ON av.train_subclass_id = ts.train_subclass_id
    GROUP BY
        av.train_class_id,
        ts.train_subclass_id,
        ts.subclass_no,
        ts.name
)
SELECT
    tc.train_class_id,
    tc.class_no,
    tc.name,
    COALESCE(
        ARRAY_AGG(
            ss.stock_subclass
            ORDER BY ss.subclass_no ASC NULLS FIRST
        ),
        ARRAY[]::train_optional_subclass_summary_notnull[]
    )
FROM subclass_summaries ss
INNER JOIN train_class tc
    ON ss.train_class_id = tc.train_class_id
GROUP BY
    tc.train_class_id,
    tc.class_no,
    tc.name
ORDER BY tc.class_no ASC;
$$;
