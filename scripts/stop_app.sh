#!/bin/bash
# Stop the running application if it exists
PID=$(pgrep -f 'netsec-employee-app-1.0.0.jar')
if [ -n "$PID" ]; then
  echo "Stopping application with PID $PID"
  kill -9 $PID
else
  echo "No running application found"
fi
