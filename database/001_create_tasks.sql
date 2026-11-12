-- ForgeTask: create the tasks table.
-- Run as forgetask_app while connected to the database you want the table in.

CREATE TABLE tasks (
  id INT AUTO_INCREMENT PRIMARY KEY,
  title VARCHAR(200) NOT NULL,
  is_done TINYINT(1) NOT NULL DEFAULT 0,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);SELECT CURRENT_USER(), DATABASE();