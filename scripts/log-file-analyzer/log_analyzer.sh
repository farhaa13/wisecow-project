#!/bin/bash

# Web Server Log Analyzer

LOG_FILE="$1"

if [ -z "$LOG_FILE" ]; then
    echo "Usage: $0 <log_file>"
    exit 1
fi

if [ ! -f "$LOG_FILE" ]; then
    echo "Error: Log file not found: $LOG_FILE"
    exit 1
fi

echo "========================================"
echo "        WEB SERVER LOG ANALYZER"
echo "========================================"

# Total requests
TOTAL_REQUESTS=$(wc -l < "$LOG_FILE")

echo "Total Requests: $TOTAL_REQUESTS"

# Count 404 errors
ERROR_404=$(awk '$9 == 404 {count++} END {print count+0}' "$LOG_FILE")

echo "404 Errors: $ERROR_404"

# Count successful requests
SUCCESS_200=$(awk '$9 == 200 {count++} END {print count+0}' "$LOG_FILE")

echo "Successful Requests (200): $SUCCESS_200"

echo ""
echo "HTTP Status Code Summary:"

awk 'NF >= 9 {count[$9]++}
     END {
         for (code in count)
             print code, count[code]
     }' "$LOG_FILE" | sort -n

echo ""
echo "Top 5 Most Requested Pages:"

awk '$7 != "" {count[$7]++}
     END {
         for (page in count)
             print count[page], page
     }' "$LOG_FILE" | sort -rn | head -5

echo ""
echo "Top 5 IP Addresses:"

awk 'NF >= 1 {count[$1]++}
     END {
         for (ip in count)
             print count[ip], ip
     }' "$LOG_FILE" | sort -rn | head -5

echo ""
echo "========================================"
echo "        ANALYSIS COMPLETED"
echo "========================================"
