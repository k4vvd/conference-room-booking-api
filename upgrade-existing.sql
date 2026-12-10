-- Only for the existing kokovihin_conference schema inspected in phpMyAdmin.
-- Export a backup first. No table or record is removed.
-- Fresh databases must use `php yii migrate` instead.
ALTER TABLE halls MODIFY image VARCHAR(500) NULL;
CREATE INDEX IF NOT EXISTS idx_bookings_hall_date_start
    ON bookings (hall_id, date, start_time);

-- Register the existing schema so later Yii migrations do not recreate tables.
CREATE TABLE IF NOT EXISTS migration (
    version VARCHAR(180) NOT NULL PRIMARY KEY,
    apply_time INT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
INSERT IGNORE INTO migration (version, apply_time) VALUES
    ('m000000_000000_base', UNIX_TIMESTAMP()),
    ('m261201_000001_create_conference_room_tables', UNIX_TIMESTAMP()),
    ('m261202_000002_align_existing_halls', UNIX_TIMESTAMP());
