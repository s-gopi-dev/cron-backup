#!/bin/bash

DB_USER="root"
DB_NAME="cron_db"

echo "Creating database..."
mysql -u $DB_USER -e "CREATE DATABASE IF NOT EXISTS $DB_NAME;"

echo "Creating tables..."
mysql -u $DB_USER $DB_NAME <<EOF
CREATE TABLE sample_table (
    id INT AUTO_INCREMENT PRIMARY KEY,
    number_value INT NOT NULL,
    text_value VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
EOF
echo "Database and schema setup completed."