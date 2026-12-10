#!/bin/bash

# Create application log directory
mkdir -p /var/log/escbash-app

# Create sample application logs
echo "service started" > /var/log/escbash-app/app.log
echo "old entries" > /var/log/escbash-app/app.log.1.old
echo "old entries" > /var/log/escbash-app/app.log.2.old
echo "old entries" > /var/log/escbash-app/app.log.3.old

# Create cleanup history file
touch /var/log/escbash-app/cleanup.log

echo "Lab environment setup completed"
