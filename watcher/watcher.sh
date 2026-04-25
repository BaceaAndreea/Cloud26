#!/bin/sh

while true; do
  echo "---- $(date) ----"
  curl -s http://api:8080 || echo "API not reachable"
  sleep 10
done
