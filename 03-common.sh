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
  echo -e "Installing $2 is $r Failure..$n" | tee -a $logfile
  exit 1
 else
  echo -e "Installing $2 is $g Success..$n" | tee -a $logfile
 fi
}