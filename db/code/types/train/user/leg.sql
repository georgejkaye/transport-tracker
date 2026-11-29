DROP TYPE IF EXISTS transport_user_train_leg_details CASCADE;
DROP TYPE IF EXISTS transport_user_train_leg_stats CASCADE;
DROP TYPE IF EXISTS transport_user_train_leg_stats_numbers CASCADE;

CREATE TYPE transport_user_train_leg_details AS (
    leg_id INTEGER_NOTNULL,
    board_station train_station_summary_notnull,
    alight_station train_station_summary_notnull,
    start_datetime TIMESTAMP_NOTNULL,
    operator train_operator_summary_notnull,
    brand train_brand_summary,
    distance DECIMAL,
    duration INTERVAL,
    delay INTEGER
);

CREATE DOMAIN transport_user_train_leg_details_notnull
AS transport_user_train_leg_details NOT NULL;

CREATE TYPE transport_user_train_leg_stats_numbers AS (
    count INTEGER_NOTNULL,
    total_distance DECIMAL_NOTNULL,
    longest_distance DECIMAL_NOTNULL,
    shortest_distance DECIMAL_NOTNULL,
    total_duration INTERVAL_NOTNULL,
    longest_duration INTERVAL_NOTNULL,
    shortest_duration INTERVAL_NOTNULL,
    total_delay INTEGER,
    longest_delay INTEGER,
    shortest_delay INTEGER
);

CREATE TYPE transport_user_train_leg_stats AS (
    count INTEGER_NOTNULL,
    total_distance DECIMAL_NOTNULL,
    longest_distance DECIMAL_NOTNULL,
    longest_distance_legs transport_user_train_leg_details[],
    shortest_distance DECIMAL_NOTNULL,
    shortest_distance_legs transport_user_train_leg_details[],
    total_duration INTERVAL_NOTNULL,
    longest_duration INTERVAL_NOTNULL,
    longest_duration_legs transport_user_train_leg_details[],
    shortest_duration INTERVAL_NOTNULL,
    shortest_duration_legs transport_user_train_leg_details[],
    total_delay INTEGER,
    longest_delay INTEGER,
    longest_delay_legs transport_user_train_leg_details[],
    shortest_delay INTEGER,
    shortest_delay_legs transport_user_train_leg_details[]
);