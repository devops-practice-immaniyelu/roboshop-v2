#!/bin/bash
user_id=$(id -u)
log_directory="/var/log/roboshop"
logfile="$log_directory/$0.log"
sudo mkdir -p "$log_directory"
sudo chown -R ec2-user:ec2-user "$log_directory"
sudo chmod -R 755 "$log_directory"
r="\e[31m"
g="\e[32m"
y="\e[33m"
n="\e[0m"
time=$(date +"%Y-%m-%d %H:%M:%S")
start_time=$(date +%s)
end_time=$(date +%s)
script_dir="$(cd "$(dirname "$0")" && pwd)"

total_time(){
time_con=$(($start_time -$end_time))
echo "the script executed total time: $time_con seconds.."
}

check_root(){
   if [ "$user_id" -ne 0 ]; then
   echo -e "$r Please execute this script in root user $n"
   exit 1
   fi
}

validate(){
  
  if [[ $1 -ne 0 ]]; then
  echo -e "$2 is $r Failure..$n" | tee -a $logfile
  exit 1
 else
  echo -e "$2 is $g Success..$n" | tee -a $logfile
 fi
}

nodejs_app(){

dnf module disable nodejs -y &>> $logfile 
validate $? "disable nodejs module"
dnf module enable nodejs:24 -y &>> $logfile 
validate $? "enable nodejs 24"
dnf install nodejs -y &>> $logfile 
validate $? "install nodejs"

}

java_app(){
dnf module enable maven:3.9 -y  &>> $logfile

validate $? "enable maven"
dnf install maven java-25-openjdk-devel -y  &>> $logfile 
alternatives --set java /usr/lib/jvm/java-25-openjdk/bin/java  &>> $logfile

validate $? "setup correct java version"

echo "export JAVA_HOME=$(dirname $(dirname $(readlink -f /usr/bin/java)))" > /etc/profile.d/java.sh
source /etc/profile.d/java.sh  &>> $logfile
echo $JAVA_HOME  &>> $logfile
validate $? "java enviornment setup"

}

systemctl_setup(){
cp "$script_dir/$app_name.service" /etc/systemd/system/$app_name.service &>> $logfile
validate $? "copy $app_name service file"
systemctl daemon-reload &>> $logfile
validate $? "reload $app_name"
systemctl enable $app_name &>> $logfile 
validate $? "enable $app_name"
systemctl start $app_name &>> $logfile 
validate $? "start $app_name"
}

application_setup(){

   if id roboshop &>/dev/null  ; then
echo "user already exist"
else
useradd --system --home /app --shell /sbin/nologin --comment "roboshop system user" roboshop &>> $logfile
fi
validate $? "add roboshop user"
if [ -d "/app" ]; then 
rm -rf /app
fi
mkdir -p /app

validate $? "validate  /app folder"
curl -L -o /tmp/$app_name.zip https://raw.githubusercontent.com/daws-92s/roboshop-documentation/refs/heads/main/artifacts/$app_name-v4.zip &>> $logfile
cd /app ; unzip /tmp/$app_name.zip &>> $logfile
validate $? "unzip $app_name zip file"
cd /app &>> $logfile 
}


python_app(){

dnf install python3.14 python3.14-pip -y &>> $logfile 
validate $? "install python pkgs"
python3.14 --version &>> $logfile 
curl -L -o /tmp/payment.zip https://raw.githubusercontent.com/daws-92s/roboshop-documentation/refs/heads/main/artifacts/$app_name-v4.zip &>> $logfile 
cd /app &>> $logfile 
unzip /tmp/$app_name.zip &>> $logfile 
validate $? "unzip payment.zip" &>> $logfile 
cd /app &>> $logfile  

}