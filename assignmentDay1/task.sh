#!/bin/bash
# =========================================
# Linux Log Automation Script
# Features:
# - Creates directories and sample logs
# - Archives and backs up logs
# - Filters logs by date
# - Summarizes log levels
# - Displays reports
# =========================================

# 1. Ask user for input
read -p "Enter the log directory path (default: /tmp/app_logs): " LOG_DIR
LOG_DIR=${LOG_DIR:-/tmp/app_logs}

read -p "Enter a date (YYYY-MM-DD) to filter logs: " FILTER_DATE

ARCHIVE_DIR="$LOG_DIR/archive"
REPORT_DIR="$LOG_DIR/report"

# 2. Create directories with error handling
mkdir -p "$LOG_DIR" "$ARCHIVE_DIR" "$REPORT_DIR" || { echo "Failed to create directories"; exit 1; }

# 3. Create sample log files automatically
echo "Generating sample logs..."
for i in {1..3}; do
    LOG_FILE="$LOG_DIR/app_log_$i.log"
    {
        echo "INFO: Application started at $(date)"
        echo "ERROR: Something went wrong at $(date)"
        echo "DEBUG: Debugging info at $(date)"
    } > "$LOG_FILE" || { echo "Failed to create $LOG_FILE"; exit 1; }
done

# 4. Set permissions
chmod 644 "$LOG_DIR"/*.log || { echo "Failed to set permissions"; exit 1; }

# 5. Archive and backup logs
mv "$LOG_DIR"/app_log_1.log "$ARCHIVE_DIR"/ || { echo "Failed to move log"; exit 1; }
cp "$LOG_DIR"/app_log_2.log "$ARCHIVE_DIR"/app_log_2_backup.log || { echo "Failed to copy log"; exit 1; }

# 6. Filter logs by date
grep "$FILTER_DATE" "$LOG_DIR"/*.log > "$REPORT_DIR/filtered_logs.txt" || echo "No logs found for $FILTER_DATE"

# 7. Extract ERROR lines and sort
grep "ERROR" "$LOG_DIR"/*.log | sort > "$REPORT_DIR/errors_sorted.txt"

# 8. Summarize log levels using awk
awk '{print $1}' "$LOG_DIR"/*.log | sort | uniq -c > "$REPORT_DIR/log_summary.txt"

# 9. Anonymize DEBUG lines using sed
sed -i 's/DEBUG:/DEBUG: [REDACTED]/g' "$LOG_DIR"/*.log

# 10. Display reports
echo "===== Log Summary ====="
cat "$REPORT_DIR/log_summary.txt"

echo "===== Errors Sorted ====="
cat "$REPORT_DIR/errors_sorted.txt"

echo "Automation complete. Reports are in $REPORT_DIR"
