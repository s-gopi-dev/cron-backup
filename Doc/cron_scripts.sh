#!/bin/bash

sed -i 's/;date.timezone =/date.timezone = Asia\/Kolkata/g' /etc/php/$(php -r 'echo PHP_MAJOR_VERSION . "." . PHP_MINOR_VERSION;')/apache2/php.ini
sed -i 's/;date.timezone =/date.timezone = Asia\/Kolkata/g' /etc/php/$(php -r 'echo PHP_MAJOR_VERSION . "." . PHP_MINOR_VERSION;')/cli/php.ini
service mariadb start
./createDB.sh
mkdir databackup

# Create cron file with TWO jobs
cat <<EOF > /etc/cron.d/myjob
* * * * * root /bin/bash /var/www/randomdata.sh >> /proc/1/fd/1 2>&1
0 1 * * * root /bin/bash /var/www/backup.sh >> /proc/1/fd/1 2>&1

EOF

chmod u=rw,go=r /etc/cron.d/myjob
service cron start
echo "Cron + MariaDB + Apache started"

# Run Apache in the foreground
exec /usr/sbin/apache2ctl -D FOREGROUND