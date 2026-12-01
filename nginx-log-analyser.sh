
#!/bin/bash

# Nginx Log Analyser

# Step 1: Get log file from argument or use default file
LOG_FILE="${1:-nginx-access.log}"

# Step 2: Check whether log file exists
if [ ! -f "$LOG_FILE" ]; then
    echo "Error: Log file does not exist!"
    exit 1
fi

# Step 3: Check whether log file is readable
if [ ! -r "$LOG_FILE" ]; then
    echo "Error: Log file is not readable!"
    exit 1
fi

# Step 4: Check whether log file is empty
if [ ! -s "$LOG_FILE" ]; then
    echo "Error: Log file is empty!"
    exit 1
fi

echo "=========================================="
echo "           NGINX LOG ANALYSER"
echo "=========================================="

# 1. Top 5 IP addresses
echo ""
echo "Top 5 IP addresses with the most requests:"

awk '{print $1}' "$LOG_FILE" |
sort |
uniq -c |
sort -nr |
head -5 |
awk '{print $2 " - " $1 " requests"}'


# 2. Top 5 most requested paths
echo ""
echo "Top 5 most requested paths:"

awk -F'"' '{print $2}' "$LOG_FILE" |
awk '{print $2}' |
sort |
uniq -c |
sort -nr |
head -5 |
awk '{print $2 " - " $1 " requests"}'


# 3. Top 5 response status codes
echo ""
echo "Top 5 response status codes:"

awk -F'"' '{print $3}' "$LOG_FILE" |
awk '{print $1}' |
sort |
uniq -c |
sort -nr |
head -5 |
awk '{print $2 " - " $1 " requests"}'


# 4. Top 5 user agents
echo ""
echo "Top 5 user agents:"

awk -F'"' '{print $6}' "$LOG_FILE" |
sort |
uniq -c |
sort -nr |
head -5 |
awk '{
    count = $1
    $1 = ""
    sub(/^[[:space:]]+/, "")
    print $0 " - " count " requests"
}'

echo ""
echo "=========================================="
echo "         ANALYSIS COMPLETED"
echo "=========================================="

