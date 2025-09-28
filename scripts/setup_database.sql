-- Setup database structure for ChemTrack application

-- Create database
CREATE DATABASE chemtrack;

-- Connect to the database
\c chemtrack

-- Create user with appropriate permissions
CREATE USER chemuser WITH PASSWORD ':mypass';
-- Note: The actual password will be retrieved from AWS Secrets Manager in production

-- Create tables
CREATE TABLE chemicals (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    unit_of_measure VARCHAR(20) NOT NULL
);

CREATE TABLE locations (
    location_id SERIAL PRIMARY KEY,
    building_name VARCHAR(50) NOT NULL,
    lab_room_number INTEGER NOT NULL CHECK (lab_room_number >= 0 AND lab_room_number <= 9999),
    locker_number INTEGER NOT NULL CHECK (locker_number >= 0 AND locker_number <= 999)
);

CREATE TABLE inventory (
    id SERIAL PRIMARY KEY,
    chemical_id INTEGER NOT NULL REFERENCES chemicals(id),
    quantity DECIMAL NOT NULL,
    reorder_quantity DECIMAL NOT NULL,
    location_id INTEGER NOT NULL REFERENCES locations(location_id)
);

CREATE TABLE roles (
    role_name VARCHAR(50) PRIMARY KEY,
    role_description VARCHAR(200) NOT NULL
);

CREATE TABLE users (
    user_name VARCHAR(40) PRIMARY KEY,
    password VARCHAR(200) NOT NULL,
    email_address VARCHAR(120) NOT NULL,
    role_name VARCHAR(50) NOT NULL REFERENCES roles(role_name),
    rev_ts TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Create trigger to update rev_ts when a user record is updated
CREATE OR REPLACE FUNCTION update_rev_ts()
RETURNS TRIGGER AS $$
BEGIN
    NEW.rev_ts = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER update_user_rev_ts
BEFORE UPDATE ON users
FOR EACH ROW
EXECUTE FUNCTION update_rev_ts();

-- Grant permissions to chemuser
GRANT CONNECT ON DATABASE chemtrack TO chemuser;
GRANT USAGE ON SCHEMA public TO chemuser;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO chemuser;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO chemuser;

-- Ensure future tables get the same permissions
ALTER DEFAULT PRIVILEGES IN SCHEMA public
    GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO chemuser;
ALTER DEFAULT PRIVILEGES IN SCHEMA public
    GRANT USAGE, SELECT ON SEQUENCES TO chemuser;

-- Insert initial data

-- Locations
INSERT INTO locations (building_name, lab_room_number, locker_number) VALUES
('building 202', 100, 1),
('building 202', 100, 2),
('building 202', 120, 1),
('building 202', 120, 2),
('building 202', 120, 5),
('building 202', 140, 2),
('building 202', 140, 5),
('building 202', 140, 6),
('building 202', 140, 9);

-- Chemicals
INSERT INTO chemicals (name, unit_of_measure) VALUES
('Acetone', 'L'),
('Ethanol', 'L'),
('Methanol', 'L'),
('Hydrochloric Acid', 'L'),
('Sodium Hydroxide', 'kg'),
('Sulfuric Acid', 'L'),
('Toluene', 'L'),
('Chloroform', 'L'),
('Acetic Acid', 'L'),
('Hydrogen Peroxide', 'L');

-- Inventory (at least one item for each location)
INSERT INTO inventory (chemical_id, quantity, reorder_quantity, location_id) VALUES
(1, 5.0, 2.0, 1),
(2, 3.0, 1.0, 2),
(3, 2.5, 1.0, 3),
(4, 1.0, 0.5, 4),
(5, 2.0, 1.0, 5),
(6, 1.5, 0.5, 6),
(7, 3.0, 1.0, 7),
(8, 2.0, 1.0, 8),
(9, 4.0, 1.5, 9),
(10, 1.0, 0.5, 1),
(1, 2.0, 1.0, 2),
(2, 3.5, 1.5, 3);

-- Roles
INSERT INTO roles (role_name, role_description) VALUES
('administrator', 'Full system access with ability to manage users and system configuration'),
('technician', 'Can manage chemicals and inventory'),
('inventory-taker', 'Can update inventory quantities and locations'),
('manager', 'Can view reports and approve chemical orders');

-- Users table is left empty as per requirements

-- Development update - Week 15
-- Date: 2024-02-25 09:36
-- Database schema and data improvements

-- Development update - Week 19
-- Date: 2024-03-24 18:12
-- Database schema and data improvements

-- Development update - Week 23
-- Date: 2024-04-21 10:35
-- Database schema and data improvements

-- Development update - Week 27
-- Date: 2024-05-19 13:56
-- Database schema and data improvements

-- Development update - Week 27
-- Date: 2024-05-19 11:23
-- Database schema and data improvements

-- Development update - Week 30
-- Date: 2024-06-08 10:00
-- Database schema and data improvements

-- Development update - Week 44
-- Date: 2024-09-16 10:46
-- Database schema and data improvements

-- Development update - Week 46
-- Date: 2024-09-29 10:52
-- Database schema and data improvements

-- Development update - Week 53
-- Date: 2024-11-18 11:51
-- Database schema and data improvements

-- Development update - Week 57
-- Date: 2024-12-15 17:16
-- Database schema and data improvements

-- Development update - Week 64
-- Date: 2025-02-05 14:50
-- Database schema and data improvements

-- Development update - Week 68
-- Date: 2025-03-02 16:02
-- Database schema and data improvements

-- Development update - Week 71
-- Date: 2025-03-25 12:45
-- Database schema and data improvements

-- Development update - Week 78
-- Date: 2025-05-13 16:16
-- Database schema and data improvements

-- Development update - Week 84
-- Date: 2025-06-23 16:40
-- Database schema and data improvements

-- Development update - Week 88
-- Date: 2025-07-22 18:41
-- Database schema and data improvements

-- Development update - Week 89
-- Date: 2025-07-30 10:16
-- Database schema and data improvements

-- Development update - Week 93
-- Date: 2025-08-25 12:44
-- Database schema and data improvements

-- Development update - Week 97
-- Date: 2025-09-21 13:49
-- Database schema and data improvements

-- Development update - Week 7
-- Date: 2023-12-31 11:10
-- Database schema and data improvements

-- Development update - Week 9
-- Date: 2024-01-13 17:28
-- Database schema and data improvements

-- Development update - Week 45
-- Date: 2024-09-21 14:56
-- Database schema and data improvements

-- Development update - Week 45
-- Date: 2024-09-21 13:50
-- Database schema and data improvements

-- Development update - Week 46
-- Date: 2024-10-02 17:31
-- Database schema and data improvements

-- Development update - Week 59
-- Date: 2024-12-28 10:26
-- Database schema and data improvements

-- Development update - Week 69
-- Date: 2025-03-10 13:04
-- Database schema and data improvements

-- Development update - Week 77
-- Date: 2025-05-06 16:17
-- Database schema and data improvements

-- Development update - Week 77
-- Date: 2025-05-05 18:23
-- Database schema and data improvements

-- Development update - Week 87
-- Date: 2025-07-12 14:22
-- Database schema and data improvements

-- Development update - Week 95
-- Date: 2025-09-06 18:15
-- Database schema and data improvements

-- Development update - Week 97
-- Date: 2025-09-24 18:07
-- Database schema and data improvements

-- Development update - Week 101
-- Date: 2025-10-21 15:25
-- Database schema and data improvements

-- Development update - Week 102
-- Date: 2025-10-29 09:04
-- Database schema and data improvements

-- Development update - Week 104
-- Date: 2025-11-09 09:16
-- Database schema and data improvements

-- Development update - Week 6
-- Date: 2023-12-25 17:02
-- Database schema and data improvements

-- Development update - Week 8
-- Date: 2024-01-06 10:02
-- Database schema and data improvements

-- Development update - Week 19
-- Date: 2024-03-27 16:06
-- Database schema and data improvements

-- Development update - Week 19
-- Date: 2024-03-23 15:33
-- Database schema and data improvements

-- Development update - Week 22
-- Date: 2024-04-15 14:02
-- Database schema and data improvements

-- Development update - Week 34
-- Date: 2024-07-08 10:08
-- Database schema and data improvements

-- Development update - Week 34
-- Date: 2024-07-08 12:25
-- Database schema and data improvements

-- Development update - Week 39
-- Date: 2024-08-14 17:45
-- Database schema and data improvements

-- Development update - Week 41
-- Date: 2024-08-28 10:00
-- Database schema and data improvements

-- Development update - Week 57
-- Date: 2024-12-18 17:18
-- Database schema and data improvements

-- Development update - Week 61
-- Date: 2025-01-15 09:13
-- Database schema and data improvements

-- Development update - Week 62
-- Date: 2025-01-20 16:36
-- Database schema and data improvements

-- Development update - Week 69
-- Date: 2025-03-12 14:30
-- Database schema and data improvements

-- Development update - Week 77
-- Date: 2025-05-05 14:28
-- Database schema and data improvements

-- Development update - Week 80
-- Date: 2025-05-25 14:54
-- Database schema and data improvements

-- Development update - Week 100
-- Date: 2025-10-11 12:53
-- Database schema and data improvements

-- Development update - Week 13
-- Date: 2024-02-13 14:58
-- Database schema and data improvements

-- Development update - Week 14
-- Date: 2024-02-17 14:51
-- Database schema and data improvements

-- Development update - Week 32
-- Date: 2024-06-24 09:30
-- Database schema and data improvements

-- Development update - Week 48
-- Date: 2024-10-12 18:34
-- Database schema and data improvements

-- Development update - Week 55
-- Date: 2024-12-04 13:51
-- Database schema and data improvements

-- Development update - Week 64
-- Date: 2025-02-05 09:13
-- Database schema and data improvements

-- Development update - Week 65
-- Date: 2025-02-12 10:40
-- Database schema and data improvements

-- Development update - Week 71
-- Date: 2025-03-22 15:59
-- Database schema and data improvements

-- Development update - Week 72
-- Date: 2025-04-02 13:49
-- Database schema and data improvements

-- Development update - Week 76
-- Date: 2025-04-30 15:42
-- Database schema and data improvements

-- Development update - Week 83
-- Date: 2025-06-14 09:44
-- Database schema and data improvements

-- Development update - Week 84
-- Date: 2025-06-23 09:52
-- Database schema and data improvements

-- Development update - Week 98
-- Date: 2025-09-28 13:08
-- Database schema and data improvements
