#!/bin/bash
# Lab 05 - Linux System Health Check
computer_name=$(hostname)
echo "Computer name: $computer_name"
uptime -p
free -h
df -h /
for service in ssh.service ssh.socket NetworkManager.service; do
    if systemctl is-active --quiet "$service"; then
        echo "$service: ACTIVE"
    else
        echo "$service: NOT ACTIVE OR CHECK FAILED"
    fi
done

