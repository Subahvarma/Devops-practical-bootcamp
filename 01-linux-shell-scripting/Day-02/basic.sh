#!/bin/bash
name="DevOps Engineer"
echo "My goal is $name"
read -p "Enter your name: " username
echo "Welcome $username"
if [ "$USER" = "ubuntu" ]; then
    echo "Ubuntu user"
else
    echo "Different user"
fi
for i in 1 2 3 4 5
do
    echo "Number: $i"
done
check_status() {
    echo "Checking server status"
}

check_status
ls /tmp
echo $?

hostname
timedatectl
whoami
uptime
free -h
du -sh
df -h

services=("nginx" "ssh")
echo "all services=: ${services[@]}"
echo "first service: ${services[0]}"

#!/bin/bash

services=("nginx" "ssh" "cron")

for service in "${services[@]}"
do
    echo "Checking service: $service"

    if systemctl is-active --quiet "$service"; then
        echo "$service is RUNNING"
    else
        echo "$service is NOT RUNNING"
    fi
done
chmod +x array.sh
./array.sh


#!/bin/bash

echo "1. Check disk"
echo "2. Check memory"
echo "3. Check uptime"

read -p "Choose an option: " choice

case "$choice" in
    1)
        df -h
        ;;
    2)
        free -h
        ;;
    3)
        uptime
        ;;
    *)
        echo "Invalid option"
        ;;
esac
chmod +x menu.sh
./menu.sh

echo "=====input validation======"
#!/bin/bash

if [ $# -ne 1 ]; then
    echo "Usage: $0 DIRECTORY"
    exit 1
fi

if [ ! -d "$1" ]; then
    echo "ERROR: Directory does not exist"
    exit 2
fi

echo "Directory exists: $1"
if [ ! -f "$LOG_FILE" ]; then
    echo "ERROR: Log file does not exist"
    exit 2
fi

if [ ! -r "$LOG_FILE" ]; then
    echo "ERROR: Cannot read log file"
    exit 3
fi








trap 'echo "Script interrupted by user"' INT

echo "Script is running..."

sleep 100
log_message "ERROR: Failed to delete ${backups[$i]}"


- set -e: Stops on many unhandled command failures.
- set -u: Treats unset variables as errors.
- set -o pipefail: Makes pipeline failures detectable even when an earlier command fails.
