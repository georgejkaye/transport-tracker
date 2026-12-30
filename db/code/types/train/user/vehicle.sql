DROP TYPE IF EXISTS transport_user_train_leg_unit_segment_out_data CASCADE;
DROP DOMAIN IF EXISTS transport_user_train_leg_unit_segment_out_data_notnull CASCADE;
DROP TYPE IF EXISTS transport_user_train_class_leg_unit_out_data CASCADE;
DROP DOMAIN IF EXISTS transport_user_train_class_leg_unit_out_data_notnull CASCADE;
DROP TYPE IF EXISTS transport_user_train_class_leg_out_data CASCADE;
DROP DOMAIN IF EXISTS transport_user_train_class_leg_out_data_notnull CASCADE;
DROP TYPE IF EXISTS transport_user_train_class_details CASCADE;
DROP DOMAIN IF EXISTS transport_user_train_class_details_notnull CASCADE;
DROP TYPE IF EXISTS transport_user_train_class_summary CASCADE;
DROP DOMAIN IF EXISTS transport_user_train_class_summary_notnull CASCADE;
DROP TYPE IF EXISTS transport_user_train_unit_leg_out_data CASCADE;
DROP DOMAIN IF EXISTS transport_user_train_unit_leg_out_data_notnull CASCADE;
DROP TYPE IF EXISTS transport_user_train_unit_details CASCADE;
DROP DOMAIN IF EXISTS transport_user_train_unit_details_notnull CASCADE;
DROP TYPE IF EXISTS transport_user_train_unit_summary CASCADE;
DROP DOMAIN IF EXISTS transport_user_train_unit_summary_notnull CASCADE;
DROP TYPE IF EXISTS transport_user_train_class_stats CASCADE;
DROP TYPE IF EXISTS transport_user_train_unit_stats CASCADE;
DROP TYPE IF EXISTS insert_bus_vehicle_result CASCADE;

CREATE TYPE transport_user_train_leg_unit_segment_out_data AS (
    start_station train_station_summary_notnull,
    plan_dep TIMESTAMP WITH TIME ZONE,
    act_dep TIMESTAMP WITH TIME ZONE,
    end_station train_station_summary_notnull,
    plan_arr TIMESTAMP WITH TIME ZONE,
    act_arr TIMESTAMP WITH TIME ZONE
);

CREATE DOMAIN transport_user_train_leg_unit_segment_out_data_notnull
AS transport_user_train_leg_unit_segment_out_data NOT NULL;

CREATE TYPE transport_user_train_class_leg_unit_out_data AS (
    train_vehicle_id INTEGER,
    vehicle_no INTEGER,
    train_subclass_id INTEGER,
    subclass_no INTEGER,
    cars INTEGER,
    segments transport_user_train_leg_unit_segment_out_data_notnull[],
    duration INTERVAL,
    distance DECIMAL
);

CREATE DOMAIN transport_user_train_class_leg_unit_out_data_notnull
AS transport_user_train_class_leg_unit_out_data NOT NULL;

CREATE TYPE transport_user_train_class_leg_out_data AS (
    leg_id INTEGER_NOTNULL,
    leg_start TIMESTAMP_NOTNULL,
    board train_station_summary_notnull,
    alight train_station_summary_notnull,
    operator train_operator_reference,
    brand train_brand_reference,
    units transport_user_train_class_leg_unit_out_data_notnull[],
    distance DECIMAL,
    duration INTERVAL
);

CREATE DOMAIN transport_user_train_class_leg_out_data_notnull
AS transport_user_train_class_leg_out_data NOT NULL;


CREATE TYPE transport_user_train_class_details AS (
    train_class_id BIGINT_NOTNULL,
    class_no INTEGER_NOTNULL,
    class_name TEXT,
    class_count INTEGER_NOTNULL,
    distance DECIMAL,
    duration INTERVAL_NOTNULL,
    class_legs transport_user_train_class_leg_out_data_notnull[]
);

CREATE DOMAIN transport_user_train_class_details_notnull
AS transport_user_train_class_details NOT NULL;

CREATE TYPE transport_user_train_class_summary AS (
    train_class_id INTEGER_NOTNULL,
    class_no INTEGER_NOTNULL,
    name TEXT,
    count INTEGER_NOTNULL,
    distance DECIMAL,
    duration INTERVAL_NOTNULL
);

CREATE DOMAIN transport_user_train_class_summary_notnull
AS transport_user_train_class_summary NOT NULL;

CREATE TYPE transport_user_train_unit_leg_out_data AS (
    leg_id INTEGER_NOTNULL,
    leg_start TIMESTAMP_NOTNULL,
    board train_station_summary_notnull,
    alight train_station_summary_notnull,
    operator train_operator_reference,
    brand train_brand_reference,
    segments transport_user_train_leg_unit_segment_out_data_notnull[],
    distance DECIMAL,
    duration INTERVAL
);

CREATE TYPE transport_user_train_unit_details AS (
    train_vehicle_id BIGINT_NOTNULL,
    vehicle_no INTEGER_NOTNULL,
    train_class_id BIGINT_NOTNULL,
    class_no INTEGER_NOTNULL,
    train_subclass_id BIGINT,
    subclass_no INTEGER,
    cars INTEGER,
    count INTEGER_NOTNULL,
    distance DECIMAL,
    duration INTERVAL_NOTNULL,
    legs transport_user_train_unit_leg_out_data[]
);

CREATE DOMAIN transport_user_train_unit_details_notnull
AS transport_user_train_unit_details NOT NULL;

CREATE TYPE transport_user_train_unit_summary AS (
    train_vehicle_id BIGINT_NOTNULL,
    unit_number INTEGER_NOTNULL,
    train_class_id  BIGINT_NOTNULL,
    unit_class INTEGER_NOTNULL,
    train_subclass_id  BIGINT_NOTNULL,
    unit_subclass INTEGER,
    unit_cars INTEGER,
    unit_count INTEGER_NOTNULL,
    distance DECIMAL,
    duration INTERVAL_NOTNULL
);

CREATE DOMAIN transport_user_train_unit_summary_notnull
AS transport_user_train_unit_summary NOT NULL;

CREATE TYPE transport_user_train_class_stats AS (
    count BIGINT_NOTNULL
);

CREATE TYPE transport_user_train_unit_stats AS (
    count BIGINT_NOTNULL
);

CREATE TYPE insert_bus_vehicle_result AS (
    bus_vehicle_id INTEGER_NOTNULL
);