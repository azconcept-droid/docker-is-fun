-- Create the demo database
CREATE DATABASE IF NOT EXISTS abcdfund_demo_db;

-- Create the demo user
CREATE USER IF NOT EXISTS 'abcdfund_demo'@'%' IDENTIFIED BY 'abcdfund_demo_pwd';

-- Grant all privileges on abcdfund_demo_db to abcdfund_demo
GRANT ALL PRIVILEGES ON abcdfund_demo_db.* TO 'abcdfund_demo'@'%';

-- Flush privileges to apply changes
FLUSH PRIVILEGES;
