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

cities=$(mysql -u root -pRoboShop@1 -e "SELECT COUNT(*) FROM cities.cities;")
if [ "$cities" -eq 0 ] || [ -z "$cities" ] ; then
mysql -h mysql.immaniyelu.shop -uroot -pRoboShop@1 < /app/db/master-data.sql  &>> $logfile
else
echo -e "table already exists..skipping $y.."
fi
mysql -h mysql.immaniyelu.shop -uroot -pRoboShop@1 < /app/db/app-user.sql  &>> $logfile
validate $? "data loading"
systemctl_setup
echo "This script ended at : $time"