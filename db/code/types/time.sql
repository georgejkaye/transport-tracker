DROP TYPE IF EXISTS call_times CASCADE;
DROP DOMAIN IF EXISTS call_times_notnull CASCADE;

CREATE TYPE call_times
AS (
    plan TIMESTAMP WITH TIME ZONE,
    act TIMESTAMP WITH TIME ZONE
);

CREATE DOMAIN call_times_notnull
AS call_times NOT NULL;