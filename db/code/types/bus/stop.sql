DROP TYPE IF EXISTS bus_stop_in_data CASCADE;
DROP TYPE IF EXISTS bus_stop_details CASCADE;

DROP DOMAIN IF EXISTS bus_stop_in_data_notnull CASCADE;
DROP DOMAIN IF EXISTS bus_stop_details_notnull CASCADE;

CREATE TYPE bus_stop_in_data AS (
    atco_code TEXT_NOTNULL,
    naptan_code TEXT_NOTNULL,
    name TEXT_NOTNULL,
    landmark TEXT,
    street TEXT_NOTNULL,
    indicator TEXT,
    bearing TEXT_NOTNULL,
    locality TEXT_NOTNULL,
    parent_locality TEXT,
    grandparent_locality TEXT,
    town TEXT,
    suburb TEXT,
    latitude DECIMAL,
    longitude DECIMAL
);

CREATE DOMAIN bus_stop_in_data_notnull
AS bus_stop_in_data NOT NULL;

CREATE TYPE bus_stop_details AS (
    bus_stop_id INTEGER_NOTNULL,
    atco_code TEXT_NOTNULL,
    naptan_code TEXT_NOTNULL,
    name TEXT_NOTNULL,
    landmark TEXT,
    street TEXT_NOTNULL,
    indicator TEXT,
    bearing TEXT_NOTNULL,
    locality TEXT_NOTNULL,
    parent_locality TEXT,
    grandparent_locality TEXT,
    town TEXT,
    suburb TEXT,
    latitude DECIMAL,
    longitude DECIMAL
);

CREATE DOMAIN bus_stop_details_notnull
AS bus_stop_details NOT NULL;