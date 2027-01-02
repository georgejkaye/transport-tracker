DROP TYPE IF EXISTS train_optional_subclass_summary CASCADE;
DROP DOMAIN IF EXISTS train_optional_subclass_summary_notnull CASCADE;
DROP TYPE IF EXISTS train_class_with_subclasses_summary CASCADE;
DROP DOMAIN IF EXISTS train_class_with_subclasses_summary_notnull CASCADE;
DROP TYPE IF EXISTS train_stock_report_out_data CASCADE;
DROP DOMAIN IF EXISTS train_stock_report_out_data_notnull CASCADE;
DROP TYPE IF EXISTS train_vehicle_summary CASCADE;
DROP DOMAIN IF EXISTS train_vehicle_summary_notnull CASCADE;
DROP TYPE IF EXISTS train_vehicle_reference CASCADE;
DROP DOMAIN IF EXISTS train_vehicle_reference_notnull CASCADE;

CREATE TYPE train_optional_subclass_summary AS (
    subclass_no INTEGER,
    name TEXT,
    stock_cars INTEGER_NOTNULL[]
);

CREATE DOMAIN train_optional_subclass_summary_notnull
AS train_optional_subclass_summary NOT NULL;

CREATE TYPE train_class_with_subclasses_summary AS (
    train_class_id BIGINT_NOTNULL,
    class_no INTEGER_NOTNULL,
    name TEXT,
    subclasses train_optional_subclass_summary_notnull[]
);

CREATE DOMAIN train_class_with_subclasses_summary_notnull
AS train_class_with_subclasses_summary NOT NULL;

CREATE TYPE train_stock_report_out_data AS (
    stock_class INTEGER,
    stock_subclass INTEGER,
    unit_number INTEGER,
    cars INTEGER
);

CREATE DOMAIN train_stock_report_out_data_notnull
AS train_stock_report_out_data NOT NULL;

CREATE TYPE train_vehicle_summary AS (
    train_vehicle_id BIGINT_NOTNULL,
    vehicle_no INTEGER_NOTNULL,
    vehicle_name TEXT,
    train_class_id BIGINT_NOTNULL,
    class_no INTEGER_NOTNULL,
    class_name TEXT,
    train_subclass_id BIGINT,
    subclass_no INTEGER,
    subclass_name TEXT,
    cars INTEGER_NOTNULL
);

CREATE DOMAIN train_vehicle_summary_notnull
AS train_vehicle_summary NOT NULL;

CREATE TYPE train_vehicle_reference AS (
    train_vehicle_id BIGINT_NOTNULL,
    vehicle_no INTEGER_NOTNULL,
    name TEXT
);

CREATE DOMAIN train_vehicle_reference_notnull
AS train_vehicle_reference NOT NULL;