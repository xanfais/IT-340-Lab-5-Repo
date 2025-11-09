#!/bin/bash

# Define log file paths
LOG_FILE="/home/xrf/developers/Lab_5_workspace/logs/timesheet.log"
DATA_COPY="/home/xrf/developers/Lab_5_workspace/data/timesheet.log"

# Ensure the log file exists
touch $LOG_FILE

# Prompt user for input
read -p "First Name: " fname
read -p "Last Name: " lname
read -p "Number of Hours Worked: " hours
read -p "Description of Work: " description

# Append the information to the log file in a readable format
echo "===== $(date) =====" >> $LOG_FILE
echo "Name: $fname $lname" >> $LOG_FILE
echo "Hours Worked: $hours" >> $LOG_FILE
echo "Description: $description" >> $LOG_FILE
echo "" >> $LOG_FILE

# Copy log file into data folder
cp $LOG_FILE $DATA_COPY
