#!/bin/bash

# Define directories and variables
MAIN_DIR=~/data_pipeline
LOG_DIR=$MAIN_DIR/logs
LOG_FILE=$LOG_DIR/preprocess.log
SUMMARY_LOG=$LOG_DIR/monitor_summary.log

# Create directory if it doesn't exist
mkdir -p "$MAIN_DIR" "$LOG_DIR"

echo "========================================" >> $SUMMARY_LOG
echo "<$(date)> Starting log monitoring..." >> $SUMMARY_LOG

ERRORS=$(grep -i "ERROR" $LOG_DIR/*.log)

if [ -n "$ERRORS" ]; then
	echo "<$(date)> Errors found during pipeline execution:" >> $SUMMARY_LOG
	echo "$ERRORS" >> $SUMMARY_LOG
	echo "Errors found! Check $SUMMARY_LOG for details."
else
	echo "<$(date)> No error found in logs." >> $SUMMARY_LOG
	echo "No errors found."
fi



# tail  /home/jesuniyig/data_pipeline/logs/preprocess.log | grep -i "error\|warning\|fail" | tee -a /home/jesuniyig/data_pipeline/logs/monitor.log

