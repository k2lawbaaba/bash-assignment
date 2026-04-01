#!/bin/bash
#mkdir -p logs
#B. system_check.sh Requirements
#
#Display
#
Disk_usage=$(df / | grep / | awk '{print $5}' | sed 's/%//')

#Memory usage (free-m)
Memory_usage=$(free-m)

#CPU load (upload)
CPU_load=$(uptime)

#log with the date
System_report_log="logs/system_report_$(date +%Y-%m-%d).log"
{
	echo "The current Disk Usage summary: $(df-h/)"
	echo ""
	if [ "$Disk_usage" -gt 80 ]; then
	        echo "Warning!!!, the current disk usage $Disk_usage% exceeds 80%"
	else
        	echo "Your system is safe. Disk usage $Disk_usage% is within safe limits"
	fi
	echo ""
	echo "Displying the current Memory usage:"
	echo "$Memory_usage"
	echo "The current CPU load:"
        echo "$CPU_load"
    	echo ""
    # Count processes
    	total_proc=$(ps -e --no-headers | wc -l)
    	echo "Total Processes Running: $total_proc"

    	echo "*************************************************"

    	# Show memory logs
    	echo "Top 5 Memory Logs:"
    	ps aux --sort=-%mem | head -n 6 | awk '{printf "%-20s %s\n",$11, $4"%"}'
    	echo "*************************************************"
} >> "$System_report_log"

echo "System reports saved successfully to $System_report_log"
