#!/bin/sh

echo "Server listening on port 5000 ..."

# netcat utility with option -l - listening port, -p - port
while true; do
  echo "Server listening on port 5000..."
  nc -l -p 5000
done