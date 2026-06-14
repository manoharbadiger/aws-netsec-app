#!/bin/bash
# Install Java 17 if not already installed
if ! command -v java &> /dev/null; then
  echo "Installing Java 17..."
  yum install -y java-23-amazon-corretto
fi

# Ensure app directory exists and is owned by ec2-user
mkdir -p /home/ec2-user/app
chown -R ec2-user:ec2-user /home/ec2-user/app
