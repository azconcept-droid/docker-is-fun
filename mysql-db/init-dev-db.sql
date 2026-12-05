-- Create the dev database
CREATE DATABASE IF NOT EXISTS abcdfund_dev_db;

-- Create the dev user
CREATE USER IF NOT EXISTS 'abcdfund_dev'@'%' IDENTIFIED BY 'abcdfund_dev_pwd';

-- Grant all privileges on abcdfund_dev_db to abcdfund_dev
GRANT ALL PRIVILEGES ON abcdfund_dev_db.* TO 'abcdfund_dev'@'%';

-- Flush privileges to apply changes
FLUSH PRIVILEGES;
