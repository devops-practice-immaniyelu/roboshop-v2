#!/bin/bash
source $script_dir/03-common.sh
check_root
validate

echo "This script started at : $time"
cp mongo.repo /etc/yum.repos.d/mongo.repo &>> $logfile
validate $? "copied the mongo.repo file"
dnf install mongodb-org -y &>> $logfile
validate $? "installing the mongodb"
systemctl enable mongod &>> $logfile
validate $? "enable mongodb"
systemctl start mongod &>> $logfile
validate $? "start the mongod"
sed -i 's/127.0.0.1/0.0.0.0/' /etc/mongod.conf &>> $logfile
validate $? "change the mongod.conf"
systemctl restart mongod &>> $logfile
validate $? "restart the mongodb"
total_time seconds..
echo "This script ended at : $time"