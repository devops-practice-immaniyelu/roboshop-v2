#!/bin/bash
app_name=payment
source ./03-common.sh
check_root

echo "This script started at : $time"

python_app

application_setup


python3.14 -m venv /app/.venv &>> $logfile 
/app/.venv/bin/pip install -r requirements.txt &>> $logfile 
validate $? "python compilation"

systemctl_setup
echo "This script ended at : $time"