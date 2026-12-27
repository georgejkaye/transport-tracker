DROP FUNCTION IF EXISTS select_train_operator_id_by_name;
DROP FUNCTION IF EXISTS select_brands_by_operator_code;
DROP FUNCTION IF EXISTS select_train_operator_details_by_code;
DROP FUNCTION IF EXISTS select_train_operator_summaries;
DROP FUNCTION IF EXISTS select_train_brand_summaries;

CREATE OR REPLACE FUNCTION select_brands_by_operator_code (
    p_operator_code TEXT_NOTNULL,
    p_run_date TIMESTAMP_NOTNULL
)
RETURNS SETOF train_brand_out_data
LANGUAGE sql
AS
$$
SELECT
    train_brand.train_brand_id,
    train_brand.brand_code,
    train_brand.brand_name,
    train_brand.bg_colour,
    train_brand.fg_colour
FROM train_brand
INNER JOIN train_operator
ON train_brand.train_operator_id = train_operator.train_operator_id
WHERE p_operator_code = train_operator.operator_code
AND p_run_date::date <@ train_operator.operation_range
ORDER BY train_brand.brand_name;
$$;

CREATE OR REPLACE FUNCTION select_train_operator_details_by_code (
    p_operator_code TEXT_NOTNULL,
    p_run_date TIMESTAMP_NOTNULL
)
RETURNS SETOF train_operator_details
LANGUAGE sql
AS
$$
SELECT
    train_operator.train_operator_id,
    train_operator.operator_code,
    train_operator.operator_name,
    train_operator.bg_colour,
    train_operator.fg_colour,
    train_operator.operation_range,
    COALESCE(train_brand_array.train_brand, ARRAY[]::train_brand_out_data[])
FROM train_operator
LEFT JOIN (
    SELECT
        train_brand.train_operator_id AS train_operator_id,
        ARRAY_AGG((
            train_brand.train_brand_id,
            train_brand.brand_code,
            train_brand.brand_name,
            train_brand.bg_colour,
            train_brand.fg_colour)::train_brand_out_data
            ORDER BY train_brand.brand_name
        ) AS train_brand
    FROM train_brand
    GROUP BY train_brand.train_operator_id
) train_brand_array
ON train_operator.train_operator_id = train_brand_array.train_operator_id
WHERE train_operator.operator_code = p_operator_code
AND train_operator.operation_range @> p_run_date::date;
$$;

CREATE OR REPLACE FUNCTION select_train_operator_details_by_id (
    p_operator_id INTEGER_NOTNULL
)
RETURNS SETOF train_operator_details
LANGUAGE sql
AS
$$
SELECT
    train_operator.train_operator_id,
    train_operator.operator_code,
    train_operator.operator_name,
    train_operator.bg_colour,
    train_operator.fg_colour,
    train_operator.operation_range,
    COALESCE(train_brand_array.train_brand, ARRAY[]::train_brand_out_data[])
FROM train_operator
LEFT JOIN (
    SELECT
        train_brand.train_operator_id AS train_operator_id,
        ARRAY_AGG((
            train_brand.train_brand_id,
            train_brand.brand_code,
            train_brand.brand_name,
            train_brand.bg_colour,
            train_brand.fg_colour)::train_brand_out_data
            ORDER BY train_brand.brand_name
        ) AS train_brand
    FROM train_brand
    GROUP BY train_brand.train_operator_id
) train_brand_array
ON train_operator.train_operator_id = train_brand_array.train_operator_id
WHERE train_operator.train_operator_id = p_operator_id;
$$;

CREATE OR REPLACE FUNCTION select_train_operator_summaries ()
RETURNS SETOF train_operator_summary
LANGUAGE sql
AS
$$
SELECT
    train_operator.train_operator_id,
    train_operator.operator_code,
    train_operator.operator_name
FROM train_operator;
$$;

CREATE OR REPLACE FUNCTION select_train_brand_summaries ()
RETURNS SETOF train_brand_summary
LANGUAGE sql
AS
$$
SELECT
    train_brand.train_brand_id,
    train_brand.brand_code,
    train_brand.brand_name
FROM train_brand;
$$;

CREATE OR REPLACE FUNCTION select_train_operator_colours ()
RETURNS SETOF train_operator_colours
LANGUAGE sql
AS
$$
SELECT
    train_operator.train_operator_id,
    train_operator.bg_colour,
    train_operator.fg_colour
FROM train_operator;
$$;

CREATE OR REPLACE FUNCTION select_train_brand_colours ()
RETURNS SETOF train_brand_colours
LANGUAGE sql
AS
$$
SELECT
    train_brand.train_brand_id,
    train_brand.bg_colour,
    train_brand.fg_colour
FROM train_brand;
$$;