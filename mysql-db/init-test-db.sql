-- Create the test database
CREATE DATABASE IF NOT EXISTS abcdfund_test_db;

-- Create the test user
CREATE USER IF NOT EXISTS 'abcdfund_test'@'%' IDENTIFIED BY 'abcdfund_test_pwd';

-- Grant all privileges on abcdfund_test_db to abcdfund_test
GRANT ALL PRIVILEGES ON abcdfund_test_db.* TO 'abcdfund_test'@'%';

-- Flush privileges to apply changes
FLUSH PRIVILEGES;
