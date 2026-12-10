#!/bin/bash
source ./03-common.sh
check_root
echo "This script started at : $time"
dnf module enable mysql:8.4 -y  &>> $logfile
validate $? "enable mysql 8.4"
dnf install mysql-server -y  &>> $logfile
validate $? "install mysql server"
systemctl enable mysqld  &>> $logfile
validate $? "enable mysqld"
systemctl start mysqld  &>> $logfile
validate $? "start mysqld"
mysql_secure_installation --set-root-pass RoboShop@1   &>> $logfile
validate $? "password rest for root user"
total_time 
echo "This script ended at : $time"