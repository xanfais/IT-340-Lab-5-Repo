#!/bin/bash

# Define paths
LOG_FILE="/home/xrf/developers/Lab_5_workspace/logs/system.log"

# Ensure the log file exists
touch $LOG_FILE

# Add timestamp
echo "===== $(date) =====" >> $LOG_FILE

# Log system uptime
echo "--- Uptime ---" >> $LOG_FILE
uptime >> $LOG_FILE

# Log memory usage
echo "--- Memory Usage ---" >> $LOG_FILE
free -h >> $LOG_FILE

# Log disk usage
echo "--- Disk Usage ---" >> $LOG_FILE
df -h >> $LOG_FILE

# Add a blank line for readability
echo "" >> $LOG_FILE
