#!/bin/bash


set -e #EXIT AT ANY POINT TO COMMAD FAIL
#set -x #DEbugg mode
# === CONFIGURATION ===
LOGFILE="reportsheet"
EMAIL="agbabiakahammed003@gmail.com"
SENDER_NAME="Agbabiaka Owolabi"
SENDER_EMAIL="olhammed1441@gmail.com"  # must match the Gmail account Postfix authenticates with
# === STEP 1: Save RAM usage ===
# Extract free/used memory summary
echo "$(date '+%Y-%m-%d %H:%M:%S') - Memory usage:" >> "$LOGFILE"
free -h >> "$LOGFILE"
echo "Summary" >> $LOGFILE
echo "RAM Usage: $(free -m | awk '/Mem:/ {print $3 "MB used / " $2 "MB total"}')" >> $LOGFILE

echo "--------------------------" >> "$LOGFILE"

# === STEP 2: If it's midnight, email the log ===
HOUR=$(date +%H)


if [ "$HOUR" -eq 00 ]; then
    # Send email with log as attachment (mailutils must be installed)
    (
          echo "From: $SENDER_NAME <$SENDER_MAIL>"
                     echo "To: $EMAIL"
	    echo "Subject: Daily RAM Usage Report ($DATE)"
        echo
        cat "$LOGFILE"
    ) | /usr/sbin/sendmail -t
    
    # Clear the log for the new day
    > "$LOGFILE"
fi

