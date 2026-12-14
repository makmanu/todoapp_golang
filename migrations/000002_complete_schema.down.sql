BEGIN;

ALTER TABLE todoapp.tasks
    DROP COLUMN description;

-- The previous schema requires names of at least three characters.
-- Rollback fails atomically if existing data violates that requirement.
ALTER TABLE todoapp.users
    DROP CONSTRAINT users_full_name_check,
    ADD CONSTRAINT users_full_name_check
        CHECK (char_length(full_name) BETWEEN 3 AND 100),
    DROP CONSTRAINT users_phone_number_format,
    DROP COLUMN phone_number;

COMMIT;
