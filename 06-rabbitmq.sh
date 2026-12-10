#!/bin/bash
source ./03-common.sh
check_root
echo "This script started at : $time"
cp rabbitmq.repo /etc/yum.repos.d/rabbitmq.repo  &>> $logfile
validate $? "copy the rabbitmq.repo file"
dnf install erlang rabbitmq-server -y  &>> $logfile
validate $? "install rabbitmq server"
systemctl enable rabbitmq-server  &>> $logfile
validate $? "enable rabbitmq server"
systemctl start rabbitmq-server &>> $logfile
validate $? "start rabbitmq server"
rabbitmqctl add_user roboshop roboshop123  &>> $logfile
validate $? "add roboshop user"
rabbitmqctl set_permissions -p / roboshop ".*" ".*" ".*"  &>> $logfile
validate $? "set permissions"
rabbitmq-plugins enable rabbitmq_management  &>> $logfile 
validate $? "enbale rabbitmq management"
rabbitmqctl set_user_tags roboshop administrator  &>> $logfile
validate $? "set user tags for admin user mysqld"
total_time
echo "This script ended at : $time"