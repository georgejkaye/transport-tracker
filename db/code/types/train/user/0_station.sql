DROP TYPE IF EXISTS transport_user_train_station_leg_summary CASCADE;
DROP DOMAIN IF EXISTS transport_user_train_station_leg_summary_notnull CASCADE;
DROP TYPE IF EXISTS transport_user_train_station_details CASCADE;
DROP DOMAIN IF EXISTS transport_user_train_station_details_notnull CASCADE;
DROP TYPE IF EXISTS transport_user_train_station_summary CASCADE;
DROP DOMAIN IF EXISTS transport_user_train_station_summary_notnull CASCADE;
DROP TYPE IF EXISTS transport_user_train_station_count_result CASCADE;
DROP DOMAIN IF EXISTS transport_user_train_station_count_result_notnull CASCADE;

CREATE TYPE transport_user_train_station_leg_summary AS (
    leg_id INTEGER_NOTNULL,
    board_station train_station_summary_notnull,
    alight_station train_station_summary_notnull,
    plan_arr TIMESTAMP WITH TIME ZONE,
    act_arr TIMESTAMP WITH TIME ZONE,
    plan_dep TIMESTAMP WITH TIME ZONE,
    act_dep TIMESTAMP WITH TIME ZONE,
    operator train_operator_summary_notnull,
    brand train_brand_summary,
    call_index INTEGER_NOTNULL,
    calls_before INTEGER_NOTNULL,
    calls_after INTEGER_NOTNULL
);

CREATE DOMAIN transport_user_train_station_leg_summary_notnull
AS transport_user_train_station_leg_summary NOT NULL;

CREATE TYPE transport_user_train_station_details AS (
    station_id INTEGER_NOTNULL,
    station_crs TEXT_NOTNULL,
    station_name TEXT_NOTNULL,
    station_operator train_operator_summary_notnull,
    station_brand train_brand_summary,
    boards BIGINT_NOTNULL,
    alights BIGINT_NOTNULL,
    calls BIGINT_NOTNULL,
    station_legs transport_user_train_station_leg_summary_notnull[]
);

CREATE DOMAIN transport_user_train_station_details_notnull
AS transport_user_train_station_details NOT NULL;

CREATE TYPE transport_user_train_station_summary AS (
    station_id INTEGER_NOTNULL,
    station_crs TEXT_NOTNULL,
    station_name TEXT_NOTNULL,
    station_operator train_operator_summary,
    station_brand train_brand_summary,
    boards BIGINT_NOTNULL,
    alights BIGINT_NOTNULL,
    calls BIGINT_NOTNULL
);

CREATE DOMAIN transport_user_train_station_summary_notnull
AS transport_user_train_station_summary NOT NULL;

CREATE TYPE transport_user_train_station_count_result
AS (
    count INTEGER_NOTNULL
);

CREATE DOMAIN transport_user_train_station_count_result_notnull
AS transport_user_train_station_count_result NOT NULL;