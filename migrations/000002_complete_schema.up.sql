BEGIN;

ALTER TABLE todoapp.users
    ADD COLUMN phone_number VARCHAR(15),
    ADD CONSTRAINT users_phone_number_format
        CHECK (phone_number ~ '^\+[1-9][0-9]{8,13}$'),
    DROP CONSTRAINT users_full_name_check,
    ADD CONSTRAINT users_full_name_check
        CHECK (char_length(full_name) BETWEEN 1 AND 100);

ALTER TABLE todoapp.tasks
    ADD COLUMN description TEXT;

COMMIT;
