#!/bin/bash
# Wait for the application to start and check it's responding
echo "Validating service..."

for i in {1..10}; do
  sleep 5
  if curl -s -o /dev/null -w "%{http_code}" http://localhost:8080/api/employees | grep -q "200"; then
    echo "Application is up and running."
    exit 0
  fi
  echo "Waiting for application to respond... attempt $i"
done

echo "Application failed to start within expected time."
exit 1
