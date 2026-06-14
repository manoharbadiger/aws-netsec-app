#!/bin/bash
cd /home/ec2-user/app

# Start the Spring Boot application in the background, logging output
nohup java -jar netsec-employee-app-1.0.0.jar > app.log 2>&1 &

echo "Application started with PID $!"
