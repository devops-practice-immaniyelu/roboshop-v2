#!/bin/bash
app_name=shipping
source ./03-common.sh
check_root

echo "This script started at : $time"

java_app

application_setup

mvn clean package &>> $logfile
mv target/shipping.jar shipping.jar &>> $logfile
validate $? "mvn compile "
dnf install mysql -y  &>> $logfile
validate $? "install mysql client"
mysql -h mysql.immaniyelu.shop -uroot -pRoboShop@1 < /app/db/master-data.sql  &>> $logfile
mysql -h mysql.immaniyelu.shop -uroot -pRoboShop@1 < /app/db/app-user.sql  &>> $logfile
validate $? "data loading"
systemctl_setup
echo "This script ended at : $time"