#!/bin/bash

echo "This script started at : $time"

app_name=cart
source ./03-common.sh
check_root

echo "This script started at : $time"

nodejs_app

application_setup

npm install &>> $logfile 
validate $? "npm install"
systemctl_setup
total_time 
echo "This script ended at : $time"