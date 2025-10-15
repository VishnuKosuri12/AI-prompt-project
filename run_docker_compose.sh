#!/bin/bash

# Script to run the ChemTrack application using Docker Compose
# Usage: ./run_docker_compose.sh
# 

# Check if AWS credentials are set
if [[ -z "${AWS_ACCESS_KEY_ID}" || -z "${AWS_SECRET_ACCESS_KEY}" ]]; then
    echo "Warning: AWS credentials are not set in the environment"
    echo "The backend service may not be able to connect to AWS services"
    echo ""
    echo "To set AWS credentials, you can use the following commands:"
    echo "export AWS_ACCESS_KEY_ID=your_access_key"
    echo "export AWS_SECRET_ACCESS_KEY=your_secret_key"
    echo "export AWS_SESSION_TOKEN=your_session_token  # if using temporary credentials"
    echo ""
    echo "Or you can add these credentials to a .env file in the same directory as docker-compose.yml:"
    echo "AWS_ACCESS_KEY_ID=your_access_key"
    echo "AWS_SECRET_ACCESS_KEY=your_secret_key"
    echo "AWS_SESSION_TOKEN=your_session_token  # if using temporary credentials"
    echo ""
    
    read -p "Do you want to continue without AWS credentials? (y/n): " -n 1 -r
    echo ""
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        echo "Exiting..."
        exit 1
    fi
fi

# Set AWS region if not already set
if [[ -z "${AWS_REGION}" ]]; then
    export AWS_REGION="us-east-1"
    echo "Setting default AWS region to us-east-1"
fi

echo "=== Starting ChemTrack application using Docker Compose ==="

# Stop any existing containers
echo "Stopping any existing containers..."
docker compose down

# Start the containers
echo "Starting containers..."
docker compose up -d

# Check if containers are running
echo ""
echo "=== Checking container status ==="
docker compose ps

echo ""
echo "=== Application is now running locally ==="
echo ""
echo "To view logs, run:"
echo "docker compose logs -f"
echo ""
echo "To stop the application, run:"
echo "docker compose down" 

# Development Update - Week 9
# Date: 2024-01-15 13:47
# Project: ChemTrack Chemical Management System


# Development Update - Week 12
# Date: 2024-02-04 18:54
# Project: ChemTrack Chemical Management System


# Development Update - Week 19
# Date: 2024-03-24 09:29
# Project: ChemTrack Chemical Management System


# Development Update - Week 27
# Date: 2024-05-19 16:25
# Project: ChemTrack Chemical Management System


# Development Update - Week 33
# Date: 2024-07-01 10:18
# Project: ChemTrack Chemical Management System


# Development Update - Week 34
# Date: 2024-07-06 10:09
# Project: ChemTrack Chemical Management System


# Development Update - Week 37
# Date: 2024-07-27 13:29
# Project: ChemTrack Chemical Management System


# Development Update - Week 50
# Date: 2024-10-29 11:32
# Project: ChemTrack Chemical Management System


# Development Update - Week 53
# Date: 2024-11-18 18:10
# Project: ChemTrack Chemical Management System


# Development Update - Week 67
# Date: 2025-02-25 10:57
# Project: ChemTrack Chemical Management System


# Development Update - Week 70
# Date: 2025-03-16 13:38
# Project: ChemTrack Chemical Management System


# Development Update - Week 91
# Date: 2025-08-10 09:14
# Project: ChemTrack Chemical Management System


# Development Update - Week 98
# Date: 2025-09-27 18:13
# Project: ChemTrack Chemical Management System


# Development Update - Week 103
# Date: 2025-11-03 18:31
# Project: ChemTrack Chemical Management System


# Development Update - Week 7
# Date: 2023-12-31 10:36
# Project: ChemTrack Chemical Management System


# Development Update - Week 29
# Date: 2024-06-02 14:06
# Project: ChemTrack Chemical Management System


# Development Update - Week 42
# Date: 2024-09-04 11:28
# Project: ChemTrack Chemical Management System


# Development Update - Week 55
# Date: 2024-12-02 13:06
# Project: ChemTrack Chemical Management System


# Development Update - Week 60
# Date: 2025-01-07 11:07
# Project: ChemTrack Chemical Management System


# Development Update - Week 75
# Date: 2025-04-21 12:25
# Project: ChemTrack Chemical Management System


# Development Update - Week 76
# Date: 2025-04-27 14:35
# Project: ChemTrack Chemical Management System


# Development Update - Week 80
# Date: 2025-05-25 09:46
# Project: ChemTrack Chemical Management System


# Development Update - Week 81
# Date: 2025-06-03 13:13
# Project: ChemTrack Chemical Management System


# Development Update - Week 84
# Date: 2025-06-25 11:35
# Project: ChemTrack Chemical Management System


# Development Update - Week 99
# Date: 2025-10-07 13:52
# Project: ChemTrack Chemical Management System


# Development Update - Week 101
# Date: 2025-10-22 18:16
# Project: ChemTrack Chemical Management System


# Development Update - Week 5
# Date: 2023-12-18 13:46
# Project: ChemTrack Chemical Management System


# Development Update - Week 6
# Date: 2023-12-27 14:31
# Project: ChemTrack Chemical Management System


# Development Update - Week 7
# Date: 2024-01-02 10:22
# Project: ChemTrack Chemical Management System


# Development Update - Week 10
# Date: 2024-01-21 13:02
# Project: ChemTrack Chemical Management System


# Development Update - Week 12
# Date: 2024-02-05 17:14
# Project: ChemTrack Chemical Management System


# Development Update - Week 33
# Date: 2024-06-30 18:18
# Project: ChemTrack Chemical Management System


# Development Update - Week 33
# Date: 2024-06-30 17:46
# Project: ChemTrack Chemical Management System


# Development Update - Week 36
# Date: 2024-07-22 13:44
# Project: ChemTrack Chemical Management System


# Development Update - Week 37
# Date: 2024-07-29 13:56
# Project: ChemTrack Chemical Management System


# Development Update - Week 40
# Date: 2024-08-20 10:59
# Project: ChemTrack Chemical Management System


# Development Update - Week 43
# Date: 2024-09-11 10:38
# Project: ChemTrack Chemical Management System


# Development Update - Week 49
# Date: 2024-10-20 14:21
# Project: ChemTrack Chemical Management System


# Development Update - Week 53
# Date: 2024-11-17 10:19
# Project: ChemTrack Chemical Management System


# Development Update - Week 58
# Date: 2024-12-21 10:18
# Project: ChemTrack Chemical Management System


# Development Update - Week 67
# Date: 2025-02-23 13:48
# Project: ChemTrack Chemical Management System


# Development Update - Week 69
# Date: 2025-03-10 10:38
# Project: ChemTrack Chemical Management System


# Development Update - Week 77
# Date: 2025-05-07 16:04
# Project: ChemTrack Chemical Management System


# Development Update - Week 77
# Date: 2025-05-05 18:57
# Project: ChemTrack Chemical Management System


# Development Update - Week 82
# Date: 2025-06-11 10:19
# Project: ChemTrack Chemical Management System


# Development Update - Week 90
# Date: 2025-08-05 13:35
# Project: ChemTrack Chemical Management System


# Development Update - Week 92
# Date: 2025-08-18 13:11
# Project: ChemTrack Chemical Management System


# Development Update - Week 97
# Date: 2025-09-23 13:00
# Project: ChemTrack Chemical Management System


# Development Update - Week 99
# Date: 2025-10-08 10:02
# Project: ChemTrack Chemical Management System


# Development Update - Week 4
# Date: 2023-12-10 15:15
# Project: ChemTrack Chemical Management System


# Development Update - Week 9
# Date: 2024-01-13 11:14
# Project: ChemTrack Chemical Management System


# Development Update - Week 9
# Date: 2024-01-15 13:49
# Project: ChemTrack Chemical Management System


# Development Update - Week 13
# Date: 2024-02-13 16:16
# Project: ChemTrack Chemical Management System


# Development Update - Week 14
# Date: 2024-02-17 17:43
# Project: ChemTrack Chemical Management System


# Development Update - Week 15
# Date: 2024-02-26 13:50
# Project: ChemTrack Chemical Management System


# Development Update - Week 15
# Date: 2024-02-26 11:40
# Project: ChemTrack Chemical Management System


# Development Update - Week 22
# Date: 2024-04-13 10:09
# Project: ChemTrack Chemical Management System


# Development Update - Week 27
# Date: 2024-05-22 12:10
# Project: ChemTrack Chemical Management System


# Development Update - Week 28
# Date: 2024-05-26 17:56
# Project: ChemTrack Chemical Management System


# Development Update - Week 32
# Date: 2024-06-23 09:28
# Project: ChemTrack Chemical Management System


# Development Update - Week 59
# Date: 2025-01-01 18:13
# Project: ChemTrack Chemical Management System


# Development Update - Week 71
# Date: 2025-03-22 11:12
# Project: ChemTrack Chemical Management System


# Development Update - Week 73
# Date: 2025-04-08 09:24
# Project: ChemTrack Chemical Management System


# Development Update - Week 86
# Date: 2025-07-07 16:07
# Project: ChemTrack Chemical Management System


# Development Update - Week 100
# Date: 2025-10-15 12:15
# Project: ChemTrack Chemical Management System

