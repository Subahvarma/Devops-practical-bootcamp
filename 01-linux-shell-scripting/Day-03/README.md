Automated Backup with Error Handling

Script: advanced_backup.sh

Objective

Automate directory backups with timestamped filenames and proper error handling.

Activities performed

Accepted source and destination directories as command-line arguments.

Validated the number of arguments.

Checked whether the source directory exists.

Created the destination directory if required.

Generated timestamped compressed backups using tar.

Recorded success and failure messages in a log file.

Used exit codes to identify execution results.

Execution

chmod +x advanced_backup.sh

mkdir -p /tmp/payment-app
echo "Application configuration" > /tmp/payment-app/config.txt

./advanced_backup.sh /tmp/payment-app /tmp/daily-backups

3. Service Monitoring

Script: service_monitor.sh

Objective

Monitor Linux services and record their current status.

Activities performed

Accepted service names as command-line arguments.

Validated service names.

Checked service status using systemctl.

[OIdentified active and inactive services.

Handled invalid service names.

Recorded service monitoring results in a log file.

Execution

chmod +x service_monitor.sh

./service_monitor.sh nginx
./service_monitor.sh ssh

4. Cron Job Automation

Objective

Schedule automated system health monitoring every five minutes.

Activities performed

Installed the cronie package.

Started and enabled the crond service.

Configured a cron job to execute the health monitoring script every five minutes.

Verified scheduled jobs using crontab -l.

Checked log updates to verify execution.

Removed the temporary testing schedule after verification.

Cron configuration

*/5 * * * * /home/thor/pop/system_health_report.sh

5. Troubleshooting and Debugging

Practised the following troubleshooting scenarios:

Executing scripts without required arguments.

Handling nonexistent source directories.

Testing invalid Linux service names.

Identifying Bash syntax errors.

Debugging scripts using execution tracing.

Verifying cron job execution.

Useful debugging commands

bash -n advanced_backup.sh

bash -x advanced_backup.sh /tmp/payment-app /tmp/daily-backups

echo $?
Conclusion

Day 3 helped me understand how Bash scripting can be used in real-world DevOps operations.

I practised automating repetitive Linux administration tasks, monitoring system health, managing backups, checking services, troubleshooting errors, and scheduling automated execution using Cron.

Next Goal: Continue developing practical DevOps skills through Linux automation, Git, AWS, Docker, Jenkins, Kubernetes, Terraform, and Ansible.

30-Day Practical DevOps Bootcamp | Day 3 Completed 🚀
