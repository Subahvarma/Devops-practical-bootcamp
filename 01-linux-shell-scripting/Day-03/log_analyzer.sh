
#!/bin/bash

# Log Analyzer Script

if [ $# -ne 1 ]; then
    echo "Usage: $0 LOG_FILE"
    exit 1
fi

LOG_FILE="$1"

if [ ! -f "$LOG_FILE" ]; then
    echo "ERROR: Log file does not exist"
    exit 2
fi

if [ ! -r "$LOG_FILE" ]; then
    echo "ERROR: Cannot read log file"
    exit 3
fi

TOTAL_LINES=$(wc -l < "$LOG_FILE")
ERROR_COUNT=$(grep -ci "ERROR" "$LOG_FILE" || true)
WARNING_COUNT=$(grep -ci "WARNING" "$LOG_FILE" || true)

echo "========== LOG ANALYZER =========="
echo "Log file: $LOG_FILE"
echo "Total lines: $TOTAL_LINES"
echo "ERROR count: $ERROR_COUNT"
echo "WARNING count: $WARNING_COUNT"
echo "=================================="

