#!/bin/bash

LOG_DIR="/opt/logs"
DATE=$(date +%Y-%m-%d)


find "$LOG_DIR" -type f -name "*.log.*" ! -name "*.gz" | while read -r FILE; do
    DIR=$(dirname "$FILE")
    BASENAME=$(basename "$FILE")
    
    NAME="${BASENAME%%.log.*}"
    REST="${BASENAME#*.log.}"
    
    NEW_NAME="${NAME}.${DATE}.log.${REST}"
    
    mv "$FILE" "$DIR/$NEW_NAME"
    gzip "$DIR/$NEW_NAME"
done

find "$LOG_DIR" -type f -name "*.gz" -mtime +10 -delete

echo "Rotacja logow zakończona."g