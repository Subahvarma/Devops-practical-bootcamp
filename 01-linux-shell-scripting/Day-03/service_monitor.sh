
#!/bin/bash

SERVICE="$1"
LOG_FILE="$HOME/service_monitor.log"

# Validate argument
if [ "$#" -ne 1 ]; then
    echo "Usage: $0 <service-name>"
    exit 1
fi

# Check whether service exists
if ! systemctl list-unit-files "${SERVICE}.service" --no-legend |
     grep -q "^${SERVICE}.service"; then

    echo "ERROR: Invalid service name: $SERVICE" | tee -a "$LOG_FILE"
    exit 2
fi

# Check service status
if systemctl is-active --quiet "$SERVICE"; then
    STATUS="ACTIVE"
    echo "$SERVICE is running."
else
    STATUS="INACTIVE"
    echo "$SERVICE is not running."
fi

# Save result
echo "$(date) | Service: $SERVICE | Status: $STATUS" >> "$LOG_FILE"

echo "Result saved in $LOG_FILE"

