DROP TYPE IF EXISTS bus_model_in_data CASCADE;
DROP TYPE IF EXISTS bus_vehicle_in_data CASCADE;
DROP TYPE IF EXISTS bus_leg_vehicle_details CASCADE;
DROP TYPE IF EXISTS bus_leg_vehicle_summary CASCADE;
DROP TYPE IF EXISTS bus_vehicle_operator_summary CASCADE;
DROP TYPE IF EXISTS bus_vehicle_details CASCADE;
DROP TYPE IF EXISTS bus_vehicle_summary CASCADE;

DROP DOMAIN IF EXISTS bus_model_in_data_notnull CASCADE;
DROP DOMAIN IF EXISTS bus_vehicle_in_data_notnull CASCADE;
DROP DOMAIN IF EXISTS bus_leg_vehicle_details_notnull CASCADE;
DROP DOMAIN IF EXISTS bus_leg_vehicle_summary_notnull CASCADE;
DROP DOMAIN IF EXISTS bus_vehicle_details_notnull CASCADE;
DROP DOMAIN IF EXISTS bus_vehicle_summary_notnull CASCADE;

CREATE TYPE bus_model_in_data AS (
    model_name TEXT_NOTNULL
);

CREATE DOMAIN bus_model_in_data_notnull AS bus_model_in_data NOT NULL;

CREATE TYPE bus_vehicle_in_data AS (
    operator_id INTEGER_NOTNULL,
    identifier TEXT,
    bustimes_id TEXT,
    numberplate TEXT_NOTNULL,
    model TEXT,
    livery_style TEXT,
    name TEXT
);

CREATE DOMAIN bus_vehicle_in_data_notnull AS bus_vehicle_in_data NOT NULL;

CREATE TYPE bus_vehicle_operator_summary AS (
    bus_operator_id INTEGER_NOTNULL,
    name TEXT_NOTNULL,
    national_operator_code TEXT_NOTNULL,
    dates DATERANGE_NOTNULL
);

CREATE TYPE bus_vehicle_details AS (
    bus_vehicle_id INTEGER_NOTNULL,
    operators bus_vehicle_operator_summary[],
    identifier TEXT,
    bustimes_id TEXT,
    numberplate TEXT_NOTNULL,
    model TEXT,
    livery_style TEXT,
    name TEXT
);

CREATE DOMAIN bus_vehicle_details_notnull AS bus_vehicle_details NOT NULL;

CREATE TYPE bus_vehicle_summary
AS (
    bus_vehicle_id INTEGER_NOTNULL,
    operators bus_vehicle_operator_summary[],
    identifier TEXT,
    numberplate TEXT_NOTNULL,
    name TEXT
);

CREATE DOMAIN bus_vehicle_summary_notnull
AS bus_vehicle_summary NOT NULL;

CREATE TYPE bus_leg_vehicle_details AS (
    bus_vehicle_id INTEGER_NOTNULL,
    operator bus_operator_summary,
    identifier TEXT,
    bustimes_id TEXT,
    numberplate TEXT_NOTNULL,
    model TEXT,
    livery_style TEXT,
    name TEXT
);

CREATE DOMAIN bus_leg_vehicle_details_notnull
AS bus_leg_vehicle_details NOT NULL;

CREATE TYPE bus_leg_vehicle_summary AS (
    bus_vehicle_id INTEGER_NOTNULL,
    operator bus_operator_summary,
    identifier TEXT,
    numberplate TEXT_NOTNULL,
    name TEXT
);

CREATE DOMAIN bus_leg_vehicle_summary_notnull
AS bus_leg_vehicle_summary NOT NULL;