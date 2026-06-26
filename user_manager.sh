#!/bin/bash

LOG_FILE="logs/user_actions.log"

echo "Linux User Management Toolkit"
echo "------------------------------"
echo "1. Show current user"
echo "2. Show system users"
echo "3. Show groups"
echo "4. Create log entry"
echo "5. Exit"

read -p "Choose an option: " choice

if [ "$choice" = "1" ]; then
	whoami
	echo "$(date): Displayed current user" >> "$LOG_FILE"

elif [ "$choice" = "2" ]; then
	cut -d: -f1 /etc/passwd
	echo "$(date): Displayed system users" >> "#LOG_FILE"

elif [ "$choice"  = "3" ]; then
	cut -d: -f1 /etc/group
	echo "$(date): Displayed groups" >> "$LOG_FILE"

elif [ "$choice" = "4" ]; then
	echo "$(date): Test log entry created" >> "$LOG_FILE"
	echo "Log entry created."

elif [ "$choice" = "5" ]; then
	echo "Goodbye."

else
	echo "Invalid option."

fi


