DROP FUNCTION IF EXISTS select_users;
DROP FUNCTION IF EXISTS select_user_by_username;

CREATE OR REPLACE FUNCTION select_users ()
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

CREATE OR REPLACE FUNCTION select_user_public_data ()
RETURNS SETOF transport_user_summary
LANGUAGE sql
AS
$$
SELECT user_id, display_name
FROM transport_user;
$$;

CREATE OR REPLACE FUNCTION select_user_by_user_id (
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