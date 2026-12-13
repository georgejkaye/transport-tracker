DROP TYPE IF EXISTS transport_user_train_leg_stats CASCADE;
DROP TYPE IF EXISTS transport_user_train_leg_stats_numbers CASCADE;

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
    longest_distance_legs train_leg_summary[],
    shortest_distance DECIMAL_NOTNULL,
    shortest_distance_legs train_leg_summary[],
    total_duration INTERVAL_NOTNULL,
    longest_duration INTERVAL_NOTNULL,
    longest_duration_legs train_leg_summary[],
    shortest_duration INTERVAL_NOTNULL,
    shortest_duration_legs train_leg_summary[],
    total_delay INTEGER,
    longest_delay INTEGER,
    longest_delay_legs train_leg_summary[],
    shortest_delay INTEGER,
    shortest_delay_legs train_leg_summary[]
);