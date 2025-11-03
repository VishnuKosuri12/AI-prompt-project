/*
  Migration: Add password reset tracking to the users table
  ---------------------------------------------------------
  Purpose: Adds a boolean flag to track if a user has an active
           password reset request.
  Database: chemtrack
*/

-- Connect to the target database
\c chemtrack

-- Add a boolean column to track password reset status.
-- Using BOOLEAN is more efficient and standard than CHAR(1).
-- The DEFAULT false clause automatically populates the column for all
-- existing users, making a separate UPDATE statement unnecessary.
ALTER TABLE users
  ADD COLUMN has_pending_password_reset BOOLEAN NOT NULL DEFAULT false;

-- Grant necessary application user permissions on the table.
-- This allows the user to read and update user records.
GRANT SELECT, UPDATE ON users TO chemuser;

-- Development update - Week 9
-- Date: 2024-01-15 17:36
-- Database schema and data improvements

-- Development update - Week 11
-- Date: 2024-01-29 13:42
-- Database schema and data improvements

-- Development update - Week 30
-- Date: 2024-06-08 15:29
-- Database schema and data improvements

-- Development update - Week 38
-- Date: 2024-08-05 11:23
-- Database schema and data improvements

-- Development update - Week 43
-- Date: 2024-09-09 17:37
-- Database schema and data improvements

-- Development update - Week 47
-- Date: 2024-10-06 15:15
-- Database schema and data improvements

-- Development update - Week 53
-- Date: 2024-11-19 18:47
-- Database schema and data improvements

-- Development update - Week 58
-- Date: 2024-12-24 13:19
-- Database schema and data improvements

-- Development update - Week 62
-- Date: 2025-01-19 16:36
-- Database schema and data improvements

-- Development update - Week 64
-- Date: 2025-02-05 12:47
-- Database schema and data improvements

-- Development update - Week 67
-- Date: 2025-02-24 12:45
-- Database schema and data improvements

-- Development update - Week 72
-- Date: 2025-04-02 15:10
-- Database schema and data improvements

-- Development update - Week 76
-- Date: 2025-04-30 15:39
-- Database schema and data improvements

-- Development update - Week 99
-- Date: 2025-10-07 15:11
-- Database schema and data improvements

-- Development update - Week 101
-- Date: 2025-10-20 12:47
-- Database schema and data improvements

-- Development update - Week 1
-- Date: 2023-11-20 13:24
-- Database schema and data improvements

-- Development update - Week 9
-- Date: 2024-01-14 10:22
-- Database schema and data improvements

-- Development update - Week 15
-- Date: 2024-02-24 09:07
-- Database schema and data improvements

-- Development update - Week 19
-- Date: 2024-03-25 17:32
-- Database schema and data improvements

-- Development update - Week 21
-- Date: 2024-04-09 17:42
-- Database schema and data improvements

-- Development update - Week 24
-- Date: 2024-04-27 13:33
-- Database schema and data improvements

-- Development update - Week 28
-- Date: 2024-05-26 17:00
-- Database schema and data improvements

-- Development update - Week 28
-- Date: 2024-05-26 10:15
-- Database schema and data improvements

-- Development update - Week 32
-- Date: 2024-06-22 18:49
-- Database schema and data improvements

-- Development update - Week 37
-- Date: 2024-07-30 15:46
-- Database schema and data improvements

-- Development update - Week 41
-- Date: 2024-08-27 18:22
-- Database schema and data improvements

-- Development update - Week 50
-- Date: 2024-10-26 17:41
-- Database schema and data improvements

-- Development update - Week 52
-- Date: 2024-11-10 09:42
-- Database schema and data improvements

-- Development update - Week 60
-- Date: 2025-01-04 15:19
-- Database schema and data improvements

-- Development update - Week 61
-- Date: 2025-01-13 10:06
-- Database schema and data improvements

-- Development update - Week 70
-- Date: 2025-03-18 16:50
-- Database schema and data improvements

-- Development update - Week 74
-- Date: 2025-04-15 10:54
-- Database schema and data improvements

-- Development update - Week 74
-- Date: 2025-04-15 13:49
-- Database schema and data improvements

-- Development update - Week 81
-- Date: 2025-06-03 12:25
-- Database schema and data improvements

-- Development update - Week 93
-- Date: 2025-08-24 18:42
-- Database schema and data improvements

-- Development update - Week 98
-- Date: 2025-10-01 10:58
-- Database schema and data improvements

-- Development update - Week 98
-- Date: 2025-10-01 14:28
-- Database schema and data improvements

-- Development update - Week 4
-- Date: 2023-12-09 11:00
-- Database schema and data improvements

-- Development update - Week 37
-- Date: 2024-07-31 18:35
-- Database schema and data improvements

-- Development update - Week 67
-- Date: 2025-02-25 16:58
-- Database schema and data improvements

-- Development update - Week 77
-- Date: 2025-05-05 11:52
-- Database schema and data improvements

-- Development update - Week 78
-- Date: 2025-05-12 18:17
-- Database schema and data improvements

-- Development update - Week 84
-- Date: 2025-06-25 09:34
-- Database schema and data improvements

-- Development update - Week 86
-- Date: 2025-07-05 18:33
-- Database schema and data improvements

-- Development update - Week 87
-- Date: 2025-07-12 11:08
-- Database schema and data improvements

-- Development update - Week 102
-- Date: 2025-10-29 13:06
-- Database schema and data improvements

-- Development update - Week 5
-- Date: 2023-12-16 14:16
-- Database schema and data improvements

-- Development update - Week 9
-- Date: 2024-01-13 14:30
-- Database schema and data improvements

-- Development update - Week 15
-- Date: 2024-02-26 16:22
-- Database schema and data improvements

-- Development update - Week 16
-- Date: 2024-03-06 14:47
-- Database schema and data improvements

-- Development update - Week 25
-- Date: 2024-05-05 17:46
-- Database schema and data improvements

-- Development update - Week 28
-- Date: 2024-05-27 13:02
-- Database schema and data improvements

-- Development update - Week 30
-- Date: 2024-06-11 12:46
-- Database schema and data improvements

-- Development update - Week 37
-- Date: 2024-07-31 11:02
-- Database schema and data improvements

-- Development update - Week 41
-- Date: 2024-08-27 12:43
-- Database schema and data improvements

-- Development update - Week 64
-- Date: 2025-02-05 15:24
-- Database schema and data improvements

-- Development update - Week 65
-- Date: 2025-02-12 12:52
-- Database schema and data improvements

-- Development update - Week 66
-- Date: 2025-02-16 16:06
-- Database schema and data improvements

-- Development update - Week 72
-- Date: 2025-04-02 10:34
-- Database schema and data improvements

-- Development update - Week 73
-- Date: 2025-04-05 18:48
-- Database schema and data improvements

-- Development update - Week 79
-- Date: 2025-05-19 16:13
-- Database schema and data improvements

-- Development update - Week 79
-- Date: 2025-05-20 17:56
-- Database schema and data improvements

-- Development update - Week 91
-- Date: 2025-08-12 16:09
-- Database schema and data improvements

-- Development update - Week 103
-- Date: 2025-11-03 10:05
-- Database schema and data improvements
