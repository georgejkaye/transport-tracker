DROP DOMAIN IF EXISTS train_brand_out_data_notnull CASCADE;
DROP DOMAIN IF EXISTS train_operator_details_notnull CASCADE;
DROP DOMAIN IF EXISTS train_operator_summary_notnull CASCADE;
DROP DOMAIN IF EXISTS train_brand_summary_notnull CASCADE;
DROP DOMAIN IF EXISTS train_operator_vehicle_summary_notnull CASCADE;

DROP TYPE IF EXISTS train_brand_out_data CASCADE;
DROP TYPE IF EXISTS train_operator_details CASCADE;
DROP TYPE IF EXISTS train_operator_summary CASCADE;
DROP TYPE IF EXISTS train_brand_summary CASCADE;
DROP TYPE IF EXISTS train_operator_or_brand_id CASCADE;
DROP TYPE IF EXISTS train_brand_colours CASCADE;
DROP TYPE IF EXISTS train_operator_colours CASCADE;
DROP TYPE IF EXISTS train_operator_vehicle_summary CASCADE;

CREATE TYPE train_brand_out_data AS (
    brand_id INTEGER_NOTNULL,
    brand_code TEXT_NOTNULL,
    brand_name TEXT_NOTNULL,
    brand_bg TEXT,
    brand_fg TEXT
);

CREATE DOMAIN train_brand_out_data_notnull
AS train_brand_out_data NOT NULL;

CREATE TYPE train_operator_details AS (
    operator_id INTEGER_NOTNULL,
    operator_code TEXT_NOTNULL,
    operator_name TEXT_NOTNULL,
    operator_bg TEXT,
    operator_fg TEXT,
    operation_range DATERANGE_NOTNULL,
    operator_brands train_brand_out_data_notnull[]
);

CREATE DOMAIN train_operator_details_notnull
AS train_operator_details NOT NULL;

CREATE TYPE train_operator_summary AS (
    train_operator_id INTEGER_NOTNULL,
    code TEXT_NOTNULL,
    name TEXT_NOTNULL
);

CREATE DOMAIN train_operator_summary_notnull
AS train_operator_summary NOT NULL;

CREATE TYPE train_brand_summary AS (
    train_brand_id INTEGER_NOTNULL,
    code TEXT_NOTNULL,
    name TEXT_NOTNULL
);

CREATE DOMAIN train_brand_summary_notnull
AS train_brand_summary NOT NULL;

CREATE TYPE train_operator_or_brand_id AS (
    operator_or_brand_id INTEGER_NOTNULL,
    is_brand BOOLEAN_NOTNULL
);

CREATE TYPE train_operator_colours AS (
    train_operator_id INTEGER_NOTNULL,
    bg_colour TEXT,
    fg_colour TEXT
);

CREATE TYPE train_brand_colours AS (
    train_brand_id INTEGER_NOTNULL,
    bg_colour TEXT,
    fg_colour TEXT
);

CREATE TYPE train_operator_vehicle_summary AS (
    train_vehicle_id BIGINT_NOTNULL,
    vehicle_no INTEGER_NOTNULL,
    vehicle_name TEXT,
    train_class_id BIGINT_NOTNULL,
    class_no INTEGER_NOTNULL,
    class_name TEXT,
    train_subclass_id BIGINT,
    subclass_no INTEGER,
    subclass_name TEXT,
    cars INTEGER_NOTNULL,
    brand train_brand_summary,
    dates DATERANGE_NOTNULL
);

CREATE DOMAIN train_operator_vehicle_summary_notnull
AS train_operator_vehicle_summary NOT NULL;