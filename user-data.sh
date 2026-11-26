#!/bin/bash
set -euxo pipefail

exec > >(tee /var/log/user-data.log | logger -t user-data -s 2>/dev/console) 2>&1

echo "CloudWatch CPU monitoring project started at $(date)"

# Wait for the instance and CloudWatch monitoring to initialize
sleep 120

echo "Starting CPU load at $(date)"

# Start one CPU-intensive process for each processor
for cpu in $(seq 1 "$(nproc)"); do
  timeout 900 bash -c 'while true; do :; done' &
done

wait

echo "CPU load completed at $(date)"