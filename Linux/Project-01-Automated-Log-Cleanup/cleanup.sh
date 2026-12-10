#!/bin/bash

# Remove old rotated application logs
rm -f /var/log/escbash-app/*.old

# Record cleanup execution
echo "Cleanup completed at $(date)"
