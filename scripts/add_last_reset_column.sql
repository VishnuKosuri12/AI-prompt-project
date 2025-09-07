-- Add last_reset column to users table
-- This script adds a last_reset column to the users table to track when passwords were last reset

-- Connect to the database
\c chemtrack

-- Add last_reset column to users table with default value of current timestamp
ALTER TABLE users ADD COLUMN last_reset TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP;

-- Grant permissions to chemuser
GRANT SELECT, UPDATE ON users TO chemuser;

-- Update existing users to have last_reset set to one week ago
UPDATE users SET last_reset = CURRENT_TIMESTAMP - INTERVAL '7 days';


-- Development update - Week 3
-- Date: 2023-12-06 13:22
-- Database schema and data improvements

-- Development update - Week 10
-- Date: 2024-01-21 14:06
-- Database schema and data improvements

-- Development update - Week 35
-- Date: 2024-07-17 11:37
-- Database schema and data improvements

-- Development update - Week 39
-- Date: 2024-08-11 13:07
-- Database schema and data improvements

-- Development update - Week 44
-- Date: 2024-09-18 15:07
-- Database schema and data improvements

-- Development update - Week 50
-- Date: 2024-10-30 15:17
-- Database schema and data improvements

-- Development update - Week 54
-- Date: 2024-11-25 09:21
-- Database schema and data improvements

-- Development update - Week 55
-- Date: 2024-12-01 18:49
-- Database schema and data improvements

-- Development update - Week 61
-- Date: 2025-01-13 09:41
-- Database schema and data improvements

-- Development update - Week 66
-- Date: 2025-02-19 10:08
-- Database schema and data improvements

-- Development update - Week 77
-- Date: 2025-05-05 16:23
-- Database schema and data improvements

-- Development update - Week 88
-- Date: 2025-07-22 15:17
-- Database schema and data improvements

-- Development update - Week 91
-- Date: 2025-08-10 17:41
-- Database schema and data improvements

-- Development update - Week 102
-- Date: 2025-10-27 18:41
-- Database schema and data improvements

-- Development update - Week 11
-- Date: 2024-01-31 17:44
-- Database schema and data improvements

-- Development update - Week 22
-- Date: 2024-04-15 13:06
-- Database schema and data improvements

-- Development update - Week 36
-- Date: 2024-07-24 18:16
-- Database schema and data improvements

-- Development update - Week 39
-- Date: 2024-08-12 14:15
-- Database schema and data improvements

-- Development update - Week 42
-- Date: 2024-08-31 14:02
-- Database schema and data improvements

-- Development update - Week 43
-- Date: 2024-09-10 15:52
-- Database schema and data improvements

-- Development update - Week 47
-- Date: 2024-10-07 09:10
-- Database schema and data improvements

-- Development update - Week 51
-- Date: 2024-11-02 18:33
-- Database schema and data improvements

-- Development update - Week 72
-- Date: 2025-03-29 15:03
-- Database schema and data improvements

-- Development update - Week 85
-- Date: 2025-07-01 11:53
-- Database schema and data improvements

-- Development update - Week 86
-- Date: 2025-07-06 16:29
-- Database schema and data improvements

-- Development update - Week 88
-- Date: 2025-07-23 16:50
-- Database schema and data improvements

-- Development update - Week 90
-- Date: 2025-08-04 12:55
-- Database schema and data improvements

-- Development update - Week 92
-- Date: 2025-08-19 09:24
-- Database schema and data improvements

-- Development update - Week 103
-- Date: 2025-11-04 09:40
-- Database schema and data improvements

-- Development update - Week 7
-- Date: 2023-12-31 14:36
-- Database schema and data improvements

-- Development update - Week 28
-- Date: 2024-05-27 14:17
-- Database schema and data improvements

-- Development update - Week 34
-- Date: 2024-07-06 13:23
-- Database schema and data improvements

-- Development update - Week 39
-- Date: 2024-08-11 10:00
-- Database schema and data improvements

-- Development update - Week 64
-- Date: 2025-02-05 17:42
-- Database schema and data improvements

-- Development update - Week 73
-- Date: 2025-04-06 10:02
-- Database schema and data improvements

-- Development update - Week 80
-- Date: 2025-05-25 12:07
-- Database schema and data improvements

-- Development update - Week 80
-- Date: 2025-05-25 18:54
-- Database schema and data improvements

-- Development update - Week 81
-- Date: 2025-06-04 11:06
-- Database schema and data improvements

-- Development update - Week 85
-- Date: 2025-06-28 10:06
-- Database schema and data improvements

-- Development update - Week 22
-- Date: 2024-04-15 12:17
-- Database schema and data improvements

-- Development update - Week 23
-- Date: 2024-04-24 09:34
-- Database schema and data improvements

-- Development update - Week 40
-- Date: 2024-08-20 17:05
-- Database schema and data improvements

-- Development update - Week 42
-- Date: 2024-09-04 16:54
-- Database schema and data improvements

-- Development update - Week 46
-- Date: 2024-10-01 14:46
-- Database schema and data improvements

-- Development update - Week 60
-- Date: 2025-01-06 10:14
-- Database schema and data improvements

-- Development update - Week 61
-- Date: 2025-01-11 10:19
-- Database schema and data improvements

-- Development update - Week 63
-- Date: 2025-01-29 14:41
-- Database schema and data improvements

-- Development update - Week 76
-- Date: 2025-04-26 14:30
-- Database schema and data improvements

-- Development update - Week 79
-- Date: 2025-05-20 17:22
-- Database schema and data improvements

-- Development update - Week 80
-- Date: 2025-05-24 11:30
-- Database schema and data improvements

-- Development update - Week 83
-- Date: 2025-06-15 13:12
-- Database schema and data improvements

-- Development update - Week 85
-- Date: 2025-07-02 18:54
-- Database schema and data improvements

-- Development update - Week 86
-- Date: 2025-07-07 13:43
-- Database schema and data improvements

-- Development update - Week 95
-- Date: 2025-09-07 17:25
-- Database schema and data improvements
