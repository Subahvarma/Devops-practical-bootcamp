
#!/bin/bash

# Linux Monitoring Tool

check_disk() {
    echo "Checking Disk Usage..."
    df -h
}

check_memory() {
    echo "Checking Memory Usage..."
    free -h
}

check_cpu() {
    echo "Checking CPU Load..."
    uptime
}

check_uptime() {
    echo "Checking System Uptime..."
    uptime -p
}

check_services() {
    echo "Checking Running Services..."
    systemctl list-units --type=service --state=running --no-pager
}


