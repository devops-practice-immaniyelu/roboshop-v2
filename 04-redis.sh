#!/bin/bash
source ./03-common.sh
check_root
validate

echo "This script started at : $time"
dnf module disable redis -y &>> $logfile
validate $? "disable redis"
dnf module enable redis:7 -y &>> $logfile
validate $? "enable redis 7"
dnf install redis -y &>> $logfile
validate $? "install redis"
sed -i -e 's/^bind 127.0.0.1/bind 0.0.0.0/' -e 's/^protected-mode yes/protected-mode no/' /etc/redis/redis.conf
validate $? "change redis.conf file"
systemctl enable redis &>> $logfile
validate $? "enable redis"
systemctl start redis &>> $logfile
validate $? "start redis"

total_time seconds..
echo "This script ended at : $time"