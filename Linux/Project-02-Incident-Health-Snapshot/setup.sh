#!/bin/bash

# Create application log directory
mkdir -p /var/log/escbash-app

# Generate sample application logs
echo "service started" > /var/log/escbash-app/app.log
echo "request handled" >> /var/log/escbash-app/app.log
echo "request handled" >> /var/log/escbash-app/app.log

echo "Lab environment setup completed"
