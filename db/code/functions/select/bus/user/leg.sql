DROP FUNCTION IF EXISTS select_bus_leg_count_user CASCADE;
DROP FUNCTION IF EXISTS select_bus_leg_summaries_user_order_date_desc CASCADE;
DROP FUNCTION IF EXISTS select_bus_leg_summaries_user_order_date_asc CASCADE;
DROP FUNCTION IF EXISTS select_bus_leg_summaries_user_datetime_order_date_desc CASCADE;
DROP FUNCTION IF EXISTS select_bus_leg_summaries_user_datetime_order_date_asc CASCADE;
DROP FUNCTION IF EXISTS select_bus_leg_summaries_user_start_datetime_order_date_desc CASCADE;
DROP FUNCTION IF EXISTS select_bus_leg_summaries_user_start_datetime_order_date_asc CASCADE;
DROP FUNCTION IF EXISTS select_bus_leg_summaries_user_end_datetime_order_date_asc CASCADE;
DROP FUNCTION IF EXISTS select_bus_leg_summaries_user_end_datetime_order_date_desc CASCADE;
DROP FUNCTION IF EXISTS select_bus_leg_details_user_leg_id CASCADE;
DROP FUNCTION IF EXISTS select_bus_leg_details_user_leg_ids CASCADE;

CREATE OR REPLACE FUNCTION select_bus_leg_count_user (
    p_user_id INTEGER_NOTNULL,
    p_start_date TIMESTAMP WITH TIME ZONE,
    p_end_date TIMESTAMP WITH TIME ZONE
)
RETURNS SETOF bus_leg_count_result
LANGUAGE sql
AS
$$
SELECT COUNT(*)
FROM transport_user_bus_leg_summary_view
WHERE user_id = p_user_id
AND (p_start_date IS NULL OR board_datetime >= p_start_date)
AND (p_end_date IS NULL OR alight_datetime < p_end_date);
$$;


CREATE OR REPLACE FUNCTION select_bus_leg_summaries_user_order_date_desc (
    p_user_id INTEGER_NOTNULL,
    p_first_row INTEGER,
    p_rows_to_return INTEGER
)
RETURNS SETOF bus_leg_summary
LANGUAGE sql
AS
$$
SELECT
    bus_leg_id,
    operator,
    services,
    vehicle,
    board_datetime,
    alight_datetime,
    board_stop,
    alight_stop,
    duration
FROM (
    SELECT
        ROW_NUMBER() OVER (
            ORDER BY board_datetime ASC
        ) - 1 AS rownum,
        transport_user_bus_leg_summary_view.bus_leg_id,
        transport_user_bus_leg_summary_view.operator,
        transport_user_bus_leg_summary_view.services,
        transport_user_bus_leg_summary_view.vehicle,
        transport_user_bus_leg_summary_view.board_datetime,
        transport_user_bus_leg_summary_view.alight_datetime,
        transport_user_bus_leg_summary_view.board_stop,
        transport_user_bus_leg_summary_view.alight_stop,
        transport_user_bus_leg_summary_view.duration
    FROM transport_user_bus_leg_summary_view
    WHERE transport_user_bus_leg_summary_view.user_id = p_user_id
)
WHERE (p_first_row IS NULL OR rownum >= p_first_row)
AND (
    (p_rows_to_return IS NULL OR p_first_row IS NULL)
    OR rownum < p_first_row + p_rows_to_return
)
$$;

CREATE OR REPLACE FUNCTION select_bus_leg_summaries_user_order_date_asc (
    p_user_id INTEGER_NOTNULL,
    p_first_row INTEGER,
    p_rows_to_return INTEGER
)
RETURNS SETOF bus_leg_summary
LANGUAGE sql
AS
$$
SELECT
    bus_leg_id,
    operator,
    services,
    vehicle,
    board_datetime,
    alight_datetime,
    board_stop,
    alight_stop,
    duration
FROM (
    SELECT
        ROW_NUMBER() OVER (
            ORDER BY board_datetime DESC
        ) - 1 AS rownum,
        transport_user_bus_leg_summary_view.bus_leg_id,
        transport_user_bus_leg_summary_view.operator,
        transport_user_bus_leg_summary_view.services,
        transport_user_bus_leg_summary_view.vehicle,
        transport_user_bus_leg_summary_view.board_datetime,
        transport_user_bus_leg_summary_view.alight_datetime,
        transport_user_bus_leg_summary_view.board_stop,
        transport_user_bus_leg_summary_view.alight_stop,
        transport_user_bus_leg_summary_view.duration
    FROM transport_user_bus_leg_summary_view
    WHERE transport_user_bus_leg_summary_view.user_id = p_user_id
)
WHERE (p_first_row IS NULL OR rownum >= p_first_row)
AND (
    (p_rows_to_return IS NULL OR p_first_row IS NULL)
    OR rownum < p_first_row + p_rows_to_return
)
$$;

CREATE OR REPLACE FUNCTION select_bus_leg_summaries_user_datetime_order_date_desc (
    p_user_id INTEGER_NOTNULL,
    p_start_datetime TIMESTAMP_NOTNULL,
    p_end_datetime TIMESTAMP_NOTNULL,
    p_first_row INTEGER,
    p_rows_to_return INTEGER
)
RETURNS SETOF bus_leg_summary
LANGUAGE sql
AS
$$
SELECT
    bus_leg_id,
    operator,
    services,
    vehicle,
    board_datetime,
    alight_datetime,
    board_stop,
    alight_stop,
    duration
FROM (
    SELECT
        ROW_NUMBER() OVER (
            ORDER BY board_datetime DESC
        ) - 1 AS rownum,
        transport_user_bus_leg_summary_view.bus_leg_id,
        transport_user_bus_leg_summary_view.operator,
        transport_user_bus_leg_summary_view.services,
        transport_user_bus_leg_summary_view.vehicle,
        transport_user_bus_leg_summary_view.board_datetime,
        transport_user_bus_leg_summary_view.alight_datetime,
        transport_user_bus_leg_summary_view.board_stop,
        transport_user_bus_leg_summary_view.alight_stop,
        transport_user_bus_leg_summary_view.duration
    FROM transport_user_bus_leg_summary_view
    WHERE transport_user_bus_leg_summary_view.user_id = p_user_id
    AND transport_user_bus_leg_summary_view.board_datetime >= p_start_datetime
    AND transport_user_bus_leg_summary_view.alight_datetime < p_end_datetime
)
WHERE (p_first_row IS NULL OR rownum >= p_first_row)
AND (
    (p_rows_to_return IS NULL OR p_first_row IS NULL)
    OR rownum < p_first_row + p_rows_to_return
)
$$;

CREATE OR REPLACE FUNCTION select_bus_leg_summaries_user_datetime_order_date_asc (
    p_user_id INTEGER_NOTNULL,
    p_start_datetime TIMESTAMP_NOTNULL,
    p_end_datetime TIMESTAMP_NOTNULL,
    p_first_row INTEGER,
    p_rows_to_return INTEGER
)
RETURNS SETOF bus_leg_summary
LANGUAGE sql
AS
$$
SELECT
    bus_leg_id,
    operator,
    services,
    vehicle,
    board_datetime,
    alight_datetime,
    board_stop,
    alight_stop,
    duration
FROM (
    SELECT
        ROW_NUMBER() OVER (
            ORDER BY board_datetime ASC
        ) - 1 AS rownum,
        transport_user_bus_leg_summary_view.bus_leg_id,
        transport_user_bus_leg_summary_view.operator,
        transport_user_bus_leg_summary_view.services,
        transport_user_bus_leg_summary_view.vehicle,
        transport_user_bus_leg_summary_view.board_datetime,
        transport_user_bus_leg_summary_view.alight_datetime,
        transport_user_bus_leg_summary_view.board_stop,
        transport_user_bus_leg_summary_view.alight_stop,
        transport_user_bus_leg_summary_view.duration
    FROM transport_user_bus_leg_summary_view
    WHERE transport_user_bus_leg_summary_view.user_id = p_user_id
    AND transport_user_bus_leg_summary_view.board_datetime >= p_start_datetime
    AND transport_user_bus_leg_summary_view.alight_datetime < p_end_datetime
)
WHERE (p_first_row IS NULL OR rownum >= p_first_row)
AND (
    (p_rows_to_return IS NULL OR p_first_row IS NULL)
    OR rownum < p_first_row + p_rows_to_return
)
$$;

CREATE OR REPLACE FUNCTION select_bus_leg_summaries_user_start_datetime_order_date_desc (
    p_user_id INTEGER_NOTNULL,
    p_start_datetime TIMESTAMP_NOTNULL,
    p_first_row INTEGER,
    p_rows_to_return INTEGER
)
RETURNS SETOF bus_leg_summary
LANGUAGE sql
AS
$$
SELECT
    bus_leg_id,
    operator,
    services,
    vehicle,
    board_datetime,
    alight_datetime,
    board_stop,
    alight_stop,
    duration
FROM (
    SELECT
        ROW_NUMBER() OVER (
            ORDER BY board_datetime DESC
        ) - 1 AS rownum,
        transport_user_bus_leg_summary_view.bus_leg_id,
        transport_user_bus_leg_summary_view.operator,
        transport_user_bus_leg_summary_view.services,
        transport_user_bus_leg_summary_view.vehicle,
        transport_user_bus_leg_summary_view.board_datetime,
        transport_user_bus_leg_summary_view.alight_datetime,
        transport_user_bus_leg_summary_view.board_stop,
        transport_user_bus_leg_summary_view.alight_stop,
        transport_user_bus_leg_summary_view.duration
    FROM transport_user_bus_leg_summary_view
    WHERE transport_user_bus_leg_summary_view.user_id = p_user_id
    AND transport_user_bus_leg_summary_view.board_datetime >= p_start_datetime
)
WHERE (p_first_row IS NULL OR rownum >= p_first_row)
AND (
    (p_rows_to_return IS NULL OR p_first_row IS NULL)
    OR rownum < p_first_row + p_rows_to_return
)
$$;

CREATE OR REPLACE FUNCTION select_bus_leg_summaries_user_start_datetime_order_date_asc (
    p_user_id INTEGER_NOTNULL,
    p_start_datetime TIMESTAMP_NOTNULL,
    p_first_row INTEGER,
    p_rows_to_return INTEGER
)
RETURNS SETOF bus_leg_summary
LANGUAGE sql
AS
$$
SELECT
    bus_leg_id,
    operator,
    services,
    vehicle,
    board_datetime,
    alight_datetime,
    board_stop,
    alight_stop,
    duration
FROM (
    SELECT
        ROW_NUMBER() OVER (
            ORDER BY board_datetime ASC
        ) - 1 AS rownum,
        transport_user_bus_leg_summary_view.bus_leg_id,
        transport_user_bus_leg_summary_view.operator,
        transport_user_bus_leg_summary_view.services,
        transport_user_bus_leg_summary_view.vehicle,
        transport_user_bus_leg_summary_view.board_datetime,
        transport_user_bus_leg_summary_view.alight_datetime,
        transport_user_bus_leg_summary_view.board_stop,
        transport_user_bus_leg_summary_view.alight_stop,
        transport_user_bus_leg_summary_view.duration
    FROM transport_user_bus_leg_summary_view
    WHERE transport_user_bus_leg_summary_view.user_id = p_user_id
    AND transport_user_bus_leg_summary_view.board_datetime >= p_start_datetime
)
WHERE (p_first_row IS NULL OR rownum >= p_first_row)
AND (
    (p_rows_to_return IS NULL OR p_first_row IS NULL)
    OR rownum < p_first_row + p_rows_to_return
)
$$;

CREATE OR REPLACE FUNCTION select_bus_leg_summaries_user_end_datetime_order_date_asc (
    p_user_id INTEGER_NOTNULL,
    p_end_datetime TIMESTAMP_NOTNULL,
    p_first_row INTEGER,
    p_rows_to_return INTEGER
)
RETURNS SETOF bus_leg_summary
LANGUAGE sql
AS
$$
SELECT
    bus_leg_id,
    operator,
    services,
    vehicle,
    board_datetime,
    alight_datetime,
    board_stop,
    alight_stop,
    duration
FROM (
    SELECT
        ROW_NUMBER() OVER (
            ORDER BY board_datetime ASC
        ) - 1 AS rownum,
        transport_user_bus_leg_summary_view.bus_leg_id,
        transport_user_bus_leg_summary_view.operator,
        transport_user_bus_leg_summary_view.services,
        transport_user_bus_leg_summary_view.vehicle,
        transport_user_bus_leg_summary_view.board_datetime,
        transport_user_bus_leg_summary_view.alight_datetime,
        transport_user_bus_leg_summary_view.board_stop,
        transport_user_bus_leg_summary_view.alight_stop,
        transport_user_bus_leg_summary_view.duration
    FROM transport_user_bus_leg_summary_view
    WHERE transport_user_bus_leg_summary_view.user_id = p_user_id
    AND transport_user_bus_leg_summary_view.alight_datetime < p_end_datetime
)
WHERE (p_first_row IS NULL OR rownum >= p_first_row)
AND (
    (p_rows_to_return IS NULL OR p_first_row IS NULL)
    OR rownum < p_first_row + p_rows_to_return
)
$$;

CREATE OR REPLACE FUNCTION select_bus_leg_summaries_user_end_datetime_order_date_desc (
    p_user_id INTEGER_NOTNULL,
    p_end_datetime TIMESTAMP_NOTNULL,
    p_first_row INTEGER,
    p_rows_to_return INTEGER
)
RETURNS SETOF bus_leg_summary
LANGUAGE sql
AS
$$
SELECT
    bus_leg_id,
    operator,
    services,
    vehicle,
    board_datetime,
    alight_datetime,
    board_stop,
    alight_stop,
    duration
FROM (
    SELECT
        ROW_NUMBER() OVER (
            ORDER BY board_datetime DESC
        ) - 1 AS rownum,
        transport_user_bus_leg_summary_view.bus_leg_id,
        transport_user_bus_leg_summary_view.operator,
        transport_user_bus_leg_summary_view.services,
        transport_user_bus_leg_summary_view.vehicle,
        transport_user_bus_leg_summary_view.board_datetime,
        transport_user_bus_leg_summary_view.alight_datetime,
        transport_user_bus_leg_summary_view.board_stop,
        transport_user_bus_leg_summary_view.alight_stop,
        transport_user_bus_leg_summary_view.duration
    FROM transport_user_bus_leg_summary_view
    WHERE transport_user_bus_leg_summary_view.user_id = p_user_id
    AND transport_user_bus_leg_summary_view.alight_datetime < p_end_datetime
)
WHERE (p_first_row IS NULL OR rownum >= p_first_row)
AND (
    (p_rows_to_return IS NULL OR p_first_row IS NULL)
    OR rownum < p_first_row + p_rows_to_return
)
$$;

CREATE OR REPLACE FUNCTION select_bus_leg_details_user_leg_id (
    p_user_id INTEGER_NOTNULL,
    p_leg_id INTEGER_NOTNULL
)
RETURNS SETOF bus_leg_details
LANGUAGE sql
AS
$$
SELECT
    transport_user_bus_leg_details_view.leg_id,
    transport_user_bus_leg_details_view.operator,
    transport_user_bus_leg_details_view.journeys,
    transport_user_bus_leg_details_view.vehicle,
    transport_user_bus_leg_details_view.calls,
    transport_user_bus_leg_details_view.duration
FROM transport_user_bus_leg_details_view
WHERE transport_user_bus_leg_details_view.user_id = p_user_id
AND transport_user_bus_leg_details_view.leg_id = p_leg_id
$$;

CREATE OR REPLACE FUNCTION select_bus_leg_details_user_leg_ids (
    p_user_id INTEGER_NOTNULL,
    p_leg_ids INTEGER_NOTNULL[]
)
RETURNS SETOF bus_leg_details
LANGUAGE sql
AS
$$
SELECT
    transport_user_bus_leg_details_view.leg_id,
    transport_user_bus_leg_details_view.operator,
    transport_user_bus_leg_details_view.journeys,
    transport_user_bus_leg_details_view.vehicle,
    transport_user_bus_leg_details_view.calls,
    transport_user_bus_leg_details_view.duration
FROM transport_user_bus_leg_details_view
WHERE transport_user_bus_leg_details_view.user_id = p_user_id
AND transport_user_bus_leg_details_view.leg_id = ANY(p_leg_ids);
$$;