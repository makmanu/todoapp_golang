BEGIN;

ALTER TABLE todoapp.users
    DROP CONSTRAINT users_phone_number_format,
    ADD CONSTRAINT users_phone_number_format
        CHECK (phone_number ~ '^\+[0-9]{9,14}$');

COMMIT;
