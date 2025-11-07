#!/bin/bash

# Directories and Variables
MAIN_DIR=~/data_pipeline
INPUT_DIR=$MAIN_DIR/input
OUTPUT_DIR=$MAIN_DIR/output
LOG_DIR=$MAIN_DIR/logs
API_URL="https://raw.githubusercontent.com/dataengineering-community/lunchpad/main/Linux/sales_data.csv"
INPUT_FILE=$INPUT_DIR/sales_data.csv
OUTPUT_FILE=$OUTPUT_DIR/cleaned_sales_data.csv
LOG_FILE=$LOG_DIR/preprocess.log
STATUS_COL_INDEX=6
EXCLUDE_VALUE="failed"

# create directories if they don't exist
mkdir -p "$MAIN_DIR" "$INPUT_DIR" "$OUTPUT_DIR" "$LOG_DIR"

# start logging
echo "========================================" >> $LOG_FILE
echo "Process run started at: $(date)." >> $LOG_FILE

# import dataset if not available
if [ ! -f "$INPUT_FILE" ]; then
	echo "[$(date)] Importing sales_data.csv..." | tee -a $LOG_FILE
	curl -s -o $INPUT_FILE $API_URL
	if [ $? -eq 0 ]; then
		echo "[$(date)] Dataset imported successfully to $INPUT_FILE." | tee -a $LOG_FILE
	else
		echo "[$(date)] ERROR: Failed to import dataset from $API_URL." | tee -a $LOG_FILE
		exit 1
	fi
else
	echo "[$(date)] Dataset already exists at $INPUT_FILE. Skipping download." | tee -a $LOG_FILE
chmod -R 754 "$INPUT_DIR"
fi

# Processing downloaded data
echo "[$(date)] Starting data cleaning..." | tee -a $LOG_FILE

# Removing unwanted columns and records with failed status
#awk -F',' -v status_col="$STATUS_COL_INDEX" -v exclude_val="$EXCLUDE_VALUE" 
awk  -v status_col="$STATUS_COL_INDEX" -v exclude_val="$EXCLUDE_VALUE" '
BEGIN { OFS = "," }
NR == 1 {
	NF--
	print
	next
}
{
	if ($status_col != exclude_cal) {
		NF--
		print
	}
}' "$INPUT_FILE" > "$OUTPUT_FILE" #save the cleaned records in the output csv file

if [ $? -eq 0 ]; then
	echo "[$(date)] Data cleaned successfully. Cleaned file saved to $OUTPUT_FILE." | tee -a $LOG_FILE
else
	echo "[$(date)] ERROR: Data cleaning failed." | tee -a $LOG_FILE
	exit 1
fi

# Process End
echo "Pipeline completed successfully at: $(date)." | tee -a $LOG_FILE
echo "========================================" >> $LOG_FILE