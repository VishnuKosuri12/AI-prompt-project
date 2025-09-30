-- Create user_preferences table for storing user preferences as key-value pairs
-- This table will store user preferences such as building and lab room

-- Connect to the database
\c chemtrack

-- Create the user_preferences table
CREATE TABLE user_preferences (
    id SERIAL PRIMARY KEY,
    user_name VARCHAR(40) NOT NULL REFERENCES users(user_name) ON DELETE CASCADE,
    preference_key VARCHAR(50) NOT NULL,
    preference_value VARCHAR(200) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(user_name, preference_key)
);

-- Create trigger to update updated_at when a preference is updated
CREATE OR REPLACE FUNCTION update_preference_timestamp()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER update_preference_timestamp
BEFORE UPDATE ON user_preferences
FOR EACH ROW
EXECUTE FUNCTION update_preference_timestamp();

-- Grant permissions to chemuser
GRANT SELECT, INSERT, UPDATE, DELETE ON user_preferences TO chemuser;
GRANT USAGE, SELECT ON SEQUENCE user_preferences_id_seq TO chemuser;

-- Insert initial data for user 'john'
INSERT INTO user_preferences (user_name, preference_key, preference_value) VALUES
('john', 'building', 'building 202'),
('john', 'lab_room', '120');

-- Create index for faster lookups
CREATE INDEX idx_user_preferences_user_name ON user_preferences(user_name);
#1212

-- Development update - Week 12
-- Date: 2024-02-03 15:26
-- Database schema and data improvements

-- Development update - Week 29
-- Date: 2024-06-05 10:05
-- Database schema and data improvements

-- Development update - Week 31
-- Date: 2024-06-18 12:14
-- Database schema and data improvements

-- Development update - Week 34
-- Date: 2024-07-06 10:11
-- Database schema and data improvements

-- Development update - Week 37
-- Date: 2024-07-29 10:07
-- Database schema and data improvements

-- Development update - Week 38
-- Date: 2024-08-03 13:28
-- Database schema and data improvements

-- Development update - Week 56
-- Date: 2024-12-09 10:31
-- Database schema and data improvements

-- Development update - Week 59
-- Date: 2025-01-01 09:05
-- Database schema and data improvements

-- Development update - Week 63
-- Date: 2025-01-26 12:41
-- Database schema and data improvements

-- Development update - Week 64
-- Date: 2025-02-04 14:58
-- Database schema and data improvements

-- Development update - Week 69
-- Date: 2025-03-09 18:49
-- Database schema and data improvements

-- Development update - Week 91
-- Date: 2025-08-13 15:52
-- Database schema and data improvements

-- Development update - Week 96
-- Date: 2025-09-13 14:32
-- Database schema and data improvements

-- Development update - Week 99
-- Date: 2025-10-05 15:35
-- Database schema and data improvements

-- Development update - Week 4
-- Date: 2023-12-12 15:34
-- Database schema and data improvements

-- Development update - Week 4
-- Date: 2023-12-12 09:48
-- Database schema and data improvements

-- Development update - Week 10
-- Date: 2024-01-23 13:20
-- Database schema and data improvements

-- Development update - Week 19
-- Date: 2024-03-25 14:19
-- Database schema and data improvements

-- Development update - Week 19
-- Date: 2024-03-25 11:23
-- Database schema and data improvements

-- Development update - Week 25
-- Date: 2024-05-08 14:10
-- Database schema and data improvements

-- Development update - Week 36
-- Date: 2024-07-20 15:08
-- Database schema and data improvements

-- Development update - Week 38
-- Date: 2024-08-04 17:22
-- Database schema and data improvements

-- Development update - Week 42
-- Date: 2024-08-31 10:22
-- Database schema and data improvements

-- Development update - Week 59
-- Date: 2024-12-31 13:55
-- Database schema and data improvements

-- Development update - Week 74
-- Date: 2025-04-15 18:03
-- Database schema and data improvements

-- Development update - Week 84
-- Date: 2025-06-22 10:04
-- Database schema and data improvements

-- Development update - Week 86
-- Date: 2025-07-06 09:38
-- Database schema and data improvements

-- Development update - Week 88
-- Date: 2025-07-23 09:51
-- Database schema and data improvements

-- Development update - Week 93
-- Date: 2025-08-24 09:06
-- Database schema and data improvements

-- Development update - Week 103
-- Date: 2025-11-04 15:24
-- Database schema and data improvements

-- Development update - Week 13
-- Date: 2024-02-11 13:45
-- Database schema and data improvements

-- Development update - Week 22
-- Date: 2024-04-17 14:36
-- Database schema and data improvements

-- Development update - Week 26
-- Date: 2024-05-12 14:36
-- Database schema and data improvements

-- Development update - Week 27
-- Date: 2024-05-18 18:46
-- Database schema and data improvements

-- Development update - Week 27
-- Date: 2024-05-18 10:35
-- Database schema and data improvements

-- Development update - Week 32
-- Date: 2024-06-23 09:02
-- Database schema and data improvements

-- Development update - Week 33
-- Date: 2024-06-30 16:57
-- Database schema and data improvements

-- Development update - Week 38
-- Date: 2024-08-03 10:53
-- Database schema and data improvements

-- Development update - Week 54
-- Date: 2024-11-25 17:53
-- Database schema and data improvements

-- Development update - Week 57
-- Date: 2024-12-18 15:00
-- Database schema and data improvements

-- Development update - Week 63
-- Date: 2025-01-26 11:16
-- Database schema and data improvements

-- Development update - Week 65
-- Date: 2025-02-08 15:53
-- Database schema and data improvements

-- Development update - Week 74
-- Date: 2025-04-12 14:46
-- Database schema and data improvements

-- Development update - Week 83
-- Date: 2025-06-14 12:31
-- Database schema and data improvements

-- Development update - Week 84
-- Date: 2025-06-25 16:09
-- Database schema and data improvements

-- Development update - Week 85
-- Date: 2025-06-30 15:12
-- Database schema and data improvements

-- Development update - Week 97
-- Date: 2025-09-24 15:48
-- Database schema and data improvements

-- Development update - Week 98
-- Date: 2025-10-01 15:42
-- Database schema and data improvements

-- Development update - Week 101
-- Date: 2025-10-21 16:11
-- Database schema and data improvements

-- Development update - Week 102
-- Date: 2025-10-27 10:06
-- Database schema and data improvements

-- Development update - Week 3
-- Date: 2023-12-06 15:04
-- Database schema and data improvements

-- Development update - Week 4
-- Date: 2023-12-09 10:46
-- Database schema and data improvements

-- Development update - Week 6
-- Date: 2023-12-27 09:10
-- Database schema and data improvements

-- Development update - Week 9
-- Date: 2024-01-13 17:37
-- Database schema and data improvements

-- Development update - Week 12
-- Date: 2024-02-05 12:00
-- Database schema and data improvements

-- Development update - Week 13
-- Date: 2024-02-12 18:22
-- Database schema and data improvements

-- Development update - Week 16
-- Date: 2024-03-06 11:45
-- Database schema and data improvements

-- Development update - Week 23
-- Date: 2024-04-24 12:12
-- Database schema and data improvements

-- Development update - Week 26
-- Date: 2024-05-11 12:47
-- Database schema and data improvements

-- Development update - Week 28
-- Date: 2024-05-25 09:24
-- Database schema and data improvements

-- Development update - Week 34
-- Date: 2024-07-10 12:34
-- Database schema and data improvements

-- Development update - Week 34
-- Date: 2024-07-08 14:39
-- Database schema and data improvements

-- Development update - Week 41
-- Date: 2024-08-25 11:18
-- Database schema and data improvements

-- Development update - Week 47
-- Date: 2024-10-05 10:36
-- Database schema and data improvements

-- Development update - Week 48
-- Date: 2024-10-12 17:59
-- Database schema and data improvements

-- Development update - Week 49
-- Date: 2024-10-22 13:34
-- Database schema and data improvements

-- Development update - Week 68
-- Date: 2025-03-01 12:34
-- Database schema and data improvements

-- Development update - Week 75
-- Date: 2025-04-23 09:24
-- Database schema and data improvements

-- Development update - Week 84
-- Date: 2025-06-25 15:25
-- Database schema and data improvements

-- Development update - Week 88
-- Date: 2025-07-21 18:30
-- Database schema and data improvements

-- Development update - Week 89
-- Date: 2025-07-29 10:28
-- Database schema and data improvements

-- Development update - Week 92
-- Date: 2025-08-19 18:14
-- Database schema and data improvements

-- Development update - Week 95
-- Date: 2025-09-06 12:58
-- Database schema and data improvements

-- Development update - Week 98
-- Date: 2025-09-30 18:57
-- Database schema and data improvements

-- Development update - Week 98
-- Date: 2025-09-30 18:13
-- Database schema and data improvements
