BEGIN;

-- Restoring the previous rule requires no existing phone numbers starting with +0.
-- The transaction leaves the schema unchanged if that requirement is not met.
ALTER TABLE todoapp.users
    DROP CONSTRAINT users_phone_number_format,
    ADD CONSTRAINT users_phone_number_format
        CHECK (phone_number ~ '^\+[1-9][0-9]{8,13}$');

COMMIT;
