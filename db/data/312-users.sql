ALTER TABLE transport_user
ADD COLUMN IF NOT EXISTS is_active BOOLEAN;

UPDATE transport_user
SET is_active = 't';

ALTER TABLE transport_user
ALTER COLUMN is_active SET NOT NULL;

ALTER TABLE transport_user
ADD COLUMN IF NOT EXISTS is_superuser BOOLEAN;

UPDATE transport_user
SET is_superuser = 'f';

ALTER TABLE transport_user
ADD COLUMN IF NOT EXISTS is_verified BOOLEAN;

UPDATE transport_user
SET is_verified = 'f';

ALTER TABLE transport_user
ALTER COLUMN is_verified SET NOT NULL;

ALTER TABLE transport_user
ADD COLUMN IF NOT EXISTS last_verify_request TIMESTAMP;

DO $$
BEGIN
    IF (
        SELECT COUNT(*)
        FROM information_schema.columns
        WHERE table_schema = current_schema()
        AND table_name = 'transport_user'
        AND column_name = 'email'
    ) = 0 THEN
        ALTER TABLE transport_user
        RENAME COLUMN user_name TO email;
    END IF;
END;
$$;