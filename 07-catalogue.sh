#!/bin/bash
app_name=catalogue
source ./03-common.sh
check_root

echo "This script started at : $time"

nodejs_app

application_setup
npm install &>> $logfile 
validate $? "npm install"

systemctl_setup

cp "$script_dir/mongo1.repo" /etc/yum.repos.d/mongo.repo &>> $logfile 
dnf install mongodb-mongosh -y &>> $logfile 
validate $? "install mongodb client"
mongosh --host mongodb.immaniyelu.shop </app/db/master-data.js &>> $logfile 
validate $? "upload the data"
total_time 
echo "This script ended at : $time"