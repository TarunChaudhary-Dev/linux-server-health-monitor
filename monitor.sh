#!/bin/bash

Log_File="health.log"
Url="http://localhost:80"
Timestamp=$(date "+%Y-%m-%d %H:%M:%S")

echo "$Timestamp" | tee -a "$Log_File"

echo "Uptime" | tee -a "$Log_File"
uptime | tee -a "$Log_File"

echo "Ram Status" | tee -a "$Log_File"
free -h | tee -a "$Log_File"

echo "Disk Status" | tee -a "$Log_File"
df -h | tee -a "$Log_File"

echo "Nginx Health Check" | tee -a "$Log_File"
Status_Code=$(curl -s -o /dev/null -w "%{http_code}" "$Url")

if [ "$Status_Code" -eq 200 ]; then
	echo "Success: Nginx Is Up (status_Code = $Status_Code)" | tee -a "$Log_File"
else 
	echo "Alert: Nginx is down (status_code =  $Status_Code)" | tee -a "$Log_File"
fi


echo "" | tee -a "$Log_File"
