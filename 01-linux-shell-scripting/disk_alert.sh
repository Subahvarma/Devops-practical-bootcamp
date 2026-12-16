#!/bin/bash

echo "========== DISK USAGE MONITOR =========="

USAGE=$(df -P / | awk 'NR==2 {gsub("%","",$5); print $5}')

echo "Root Filesystem Usage: ${USAGE}%"

if [ "$USAGE" -gt 80 ]; then
    echo "WARNING: Disk usage is above 80%!"
else
    echo "NORMAL: Disk usage is within limits."
fi

echo "========================================"

#!/bin/bash

echo "========== NGINX SERVICE CHECK =========="

if systemctl is-active --quiet nginx; then
    echo "RUNNING: Nginx service is active."
else
    echo "STOPPED: Nginx service is inactive."
fi

echo "========================================="
