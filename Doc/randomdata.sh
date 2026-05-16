#!/bin/bash

DB_USER="root"
DB_NAME="cron_db"

RAND_NUM=$((RANDOM % 1000))
RAND_TEXT="data_$RANDOM"

echo "[$(date)] Inserting: $RAND_NUM, $RAND_TEXT"
mysql -u$DB_USER $DB_NAME <<EOF
INSERT INTO sample_table (number_value, text_value, created_at)
VALUES ($RAND_NUM, '$RAND_TEXT', NOW());
EOF
echo "[$(date)] Insert Done"