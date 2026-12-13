DROP TYPE IF EXISTS transport_user_bus_operator_leg_summary CASCADE;
DROP TYPE IF EXISTS transport_user_bus_operator_details CASCADE;
DROP TYPE IF EXISTS transport_user_bus_operator_summary CASCADE;

CREATE TYPE transport_user_bus_operator_leg_summary AS (
    bus_leg_id INTEGER_NOTNULL,
    services bus_service_summary[],
    board_datetime TIMESTAMP_NOTNULL,
    alight_datetime TIMESTAMP_NOTNULL,
    board_stop bus_leg_summary_board_stop,
    alight_stop bus_leg_summary_alight_stop,
    duration INTERVAL
);

CREATE TYPE transport_user_bus_operator_details AS (
    bus_operator_id INTEGER_NOTNULL,
    name TEXT_NOTNULL,
    national_operator_code TEXT_NOTNULL,
    count INTEGER_NOTNULL,
    duration INTERVAL_NOTNULL,
    legs transport_user_bus_operator_leg_summary[]
);

CREATE TYPE transport_user_bus_operator_summary AS (
    bus_operator_id INTEGER_NOTNULL,
    name TEXT_NOTNULL,
    national_operator_code TEXT_NOTNULL,
    count INTEGER_NOTNULL,
    duration INTERVAL_NOTNULL
);
