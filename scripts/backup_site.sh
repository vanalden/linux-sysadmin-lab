#!/bin/bash

# 1. Define variables (current timestamp and directories)
DATE=$(date +%Y-%m-%d_%H-%M)
SOURCE="/var/www/html"
DESTINATION="$HOME/backups"

# 2. Create the backup directory if it does not exist
mkdir -p "$DESTINATION"

# 3. Compress the website into a timestamped archive
tar -czf "$DESTINATION/site_$DATE.tar.gz" "$SOURCE"

# 4. Check if the backup succeeded ($? equals 0 if OK)
if [ $? -eq 0 ]; then
    echo "[$DATE] Backup successful: site_$DATE.tar.gz"
else
    echo "[$DATE] ERROR during backup!"
fi
