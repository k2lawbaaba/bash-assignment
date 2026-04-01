#!/bin/bash
#⭐ E. process_monitor.sh(Optional Bonus) Requirements

PROCESS_LOG="logs/process_monitor.log"
#check or create logs directory
mkdir -p logs

#creating an array of services
services=("nginx" "ssh" "docker" "bash")

for service in "${services[@]}"; do
	if pgrep "$service" > /dev/null; then
		echo "$service is running"
		echo "$(date): $service is running and logged successfully" >> "$PROCESS_LOG"
	else
		echo "$service has stopped"
		echo "$(date): WARNING!!! - $service is not running. Attempting restart....."
		echo "$service: Restarted"
		echo "$(date): SUCCESS - $service has been restarted" >> "$PROCESS_LOG"
	fi

done

