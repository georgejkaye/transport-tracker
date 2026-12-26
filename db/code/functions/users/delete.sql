DROP FUNCTION IF EXISTS delete_user;

CREATE OR REPLACE FUNCTION delete_user (
    p_user_id INTEGER_NOTNULL
)
RETURNS VOID
LANGUAGE sql
AS
$$
DELETE FROM transport_user
WHERE user_id = p_user_id;
$$;