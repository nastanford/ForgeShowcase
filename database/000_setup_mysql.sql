-- ForgeTask MySQL setup
-- Run once as a MySQL admin user (for example root).
-- Replace ChangeThisPassword with your own password before running,
-- and put the same password in your local .env file.

CREATE DATABASE IF NOT EXISTS forgetask
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

CREATE USER IF NOT EXISTS 'forgetask_app'@'localhost'
  IDENTIFIED BY 'ChangeThisPassword';

GRANT ALL PRIVILEGES ON forgetask.* TO 'forgetask_app'@'localhost';