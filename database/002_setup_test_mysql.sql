-- ForgeTask test database setup.
-- Run once as a MySQL admin user (for example root).

CREATE DATABASE IF NOT EXISTS forgetask_test
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

GRANT ALL PRIVILEGES ON forgetask_test.* TO 'forgetask_app'@'localhost';