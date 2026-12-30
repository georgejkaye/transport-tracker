DROP DOMAIN IF EXISTS train_service_summary_notnull CASCADE;

DROP TYPE IF EXISTS train_service_summary CASCADE;

CREATE TYPE train_service_summary AS (
    service_id INTEGER_NOTNULL,
    unique_identifier TEXT_NOTNULL,
    run_date TIMESTAMP_NOTNULL,
    headcode TEXT_NOTNULL,
    start_datetime TIMESTAMP_NOTNULL,
    origins train_station_summary_notnull[],
    destinations train_station_summary_notnull[],
    operator train_operator_reference_notnull,
    brand train_brand_reference
);

CREATE DOMAIN train_service_summary_notnull
AS train_service_summary NOT NULL;
