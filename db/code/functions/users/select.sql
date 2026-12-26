DROP FUNCTION IF EXISTS select_user_details;
DROP FUNCTION IF EXISTS select_user_summaries;
DROP FUNCTION IF EXISTS select_user_details_by_user_id;
DROP FUNCTION IF EXISTS select_user_details_by_email;
DROP FUNCTION IF EXISTS select_user_summary_by_user_id;

CREATE OR REPLACE FUNCTION select_user_details ()
RETURNS SETOF transport_user_details
LANGUAGE sql
AS
$$
SELECT
    user_id,
    email,
    display_name,
    hashed_password,
    is_active,
    is_superuser,
    is_verified,
    last_verify_request
FROM transport_user;
$$;

CREATE OR REPLACE FUNCTION select_user_summaries ()
RETURNS SETOF transport_user_summary
LANGUAGE sql
AS
$$
SELECT user_id, display_name
FROM transport_user;
$$;

CREATE OR REPLACE FUNCTION select_user_details_by_user_id (
    p_user_id INTEGER_NOTNULL
)
RETURNS SETOF transport_user_details
LANGUAGE sql
AS
$$
SELECT
    user_id,
    email,
    display_name,
    hashed_password,
    is_active,
    is_superuser,
    is_verified,
    last_verify_request
FROM transport_user
WHERE user_id = p_user_id;
$$;

CREATE OR REPLACE FUNCTION select_user_details_by_email (
    p_email TEXT_NOTNULL
)
RETURNS SETOF transport_user_details
LANGUAGE sql
AS
$$
SELECT
    user_id,
    email,
    display_name,
    hashed_password,
    is_active,
    is_superuser,
    is_verified,
    last_verify_request
FROM transport_user
WHERE email = p_email;
$$;

CREATE OR REPLACE FUNCTION select_user_summary_by_user_id (
    p_user_id INTEGER_NOTNULL
)
RETURNS SETOF transport_user_summary
LANGUAGE sql
AS
$$
SELECT
    user_id,
    display_name
FROM transport_user
WHERE user_id = p_user_id;
$$;

CREATE OR REPLACE FUNCTION select_user_home_stats_by_user_id (
    p_user_id INTEGER_NOTNULL
)
RETURNS SETOF transport_user_home_stats
LANGUAGE sql
AS
$$
SELECT
    p_user_id AS user_id,
    (
        SELECT LEAST(
            (
                SELECT MIN(board_datetime)
                FROM transport_user_train_leg_summary_view
                WHERE user_id = p_user_id
            ),
            (
                SELECT MIN(board_datetime)
                FROM transport_user_bus_leg_summary_view
                WHERE user_id = p_user_id
            )
        )
    ) AS first_recording,
    (
        SELECT COUNT(*)
        FROM transport_user_train_leg
        WHERE user_id = p_user_id
    ) AS train_count,
    (
        SELECT COUNT(*)
        FROM transport_user_bus_leg
        WHERE user_id = p_user_id
    ) AS bus_count;
$$;