DROP FUNCTION IF EXISTS insert_user CASCADE;

CREATE OR REPLACE FUNCTION insert_user (
    p_email TEXT,
    p_display_name TEXT,
    p_hashed_password TEXT
) RETURNS transport_user_details
LANGUAGE sql
AS
$$
INSERT INTO transport_user (
    email,
    display_name,
    hashed_password,
    is_active,
    is_superuser,
    is_verified)
VALUES (
    p_email,
    p_display_name,
    p_hashed_password,
    't',
    'f',
    'f'
)
RETURNING
    user_id,
    email,
    display_name,
    hashed_password,
    is_active,
    is_superuser,
    is_verified,
    last_verify_request
$$;