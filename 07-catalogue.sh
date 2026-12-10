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
data=$(mongosh --host localhost --quiet --eval 'db.getSiblingDB("catalogue").products.countDocuments()')
if [ "$data" -eq 0 ] || [ -z "$data" ];then
mongosh --host mongodb.immaniyelu.shop </app/db/master-data.js &>> $logfile
else 
 echo "data already loaded in mongodb database..I am skipping"
fi 
validate $? "upload the data"
total_time 
echo "This script ended at : $time"