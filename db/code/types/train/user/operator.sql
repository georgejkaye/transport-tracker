DROP TYPE IF EXISTS transport_user_train_operator_leg_summary CASCADE;
DROP DOMAIN IF EXISTS transport_user_train_operator_leg_summary_notnull CASCADE;
DROP TYPE IF EXISTS transport_user_train_operator_details CASCADE;
DROP DOMAIN IF EXISTS transport_user_train_operator_details_notnull CASCADE;
DROP TYPE IF EXISTS transport_user_train_brand_details CASCADE;
DROP DOMAIN IF EXISTS transport_user_train_brand_details_notnull CASCADE;
DROP TYPE IF EXISTS transport_user_train_operator_summary CASCADE;
DROP DOMAIN IF EXISTS transport_user_train_operator_summary_notnull CASCADE;
DROP TYPE IF EXISTS transport_user_train_operator_stats CASCADE;

CREATE TYPE transport_user_train_operator_leg_summary
AS (
    train_leg_id INTEGER_NOTNULL,
    board_station train_station_summary_notnull,
    board_datetime TIMESTAMP_NOTNULL,
    alight_station train_station_summary_notnull,
    alight_datetime TIMESTAMP_NOTNULL,
    distance DECIMAL,
    duration INTERVAL_NOTNULL,
    delay INTEGER
);

CREATE DOMAIN transport_user_train_operator_leg_summary_notnull
AS transport_user_train_operator_leg_summary NOT NULL;

CREATE TYPE transport_user_train_operator_details AS (
    train_operator_id INTEGER_NOTNULL,
    code TEXT_NOTNULL,
    name TEXT_NOTNULL,
    count INTEGER_NOTNULL,
    duration INTERVAL_NOTNULL,
    distance DECIMAL_NOTNULL,
    delay INTEGER_NOTNULL,
    legs transport_user_train_operator_leg_summary[]
);

CREATE DOMAIN transport_user_train_operator_details_notnull
AS transport_user_train_operator_details NOT NULL;

CREATE TYPE transport_user_train_brand_details AS (
    train_brand_id INTEGER_NOTNULL,
    code TEXT_NOTNULL,
    name TEXT_NOTNULL,
    count INTEGER_NOTNULL,
    duration INTERVAL_NOTNULL,
    distance DECIMAL_NOTNULL,
    delay INTEGER_NOTNULL,
    legs transport_user_train_operator_leg_summary_notnull[]
);

CREATE DOMAIN transport_user_train_brand_details_notnull
AS transport_user_train_brand_details NOT NULL;

CREATE TYPE transport_user_train_operator_summary AS (
    train_operator_id INTEGER_NOTNULL,
    code TEXT_NOTNULL,
    name TEXT_NOTNULL,
    is_brand BOOLEAN_NOTNULL,
    count INTEGER_NOTNULL,
    duration INTERVAL_NOTNULL,
    distance DECIMAL_NOTNULL,
    delay INTEGER_NOTNULL
);

CREATE DOMAIN transport_user_train_operator_summary_notnull
AS transport_user_train_operator_summary NOT NULL;