#!/bin/sh

PORT_TO_KILL=54086

# Check if lsof command is available
if command -v lsof >/dev/null 2>&1; then
    # Use lsof to find processes using the specified port and exclude "idea" processes
    PIDS=$(lsof -ti :$PORT_TO_KILL | grep -v "idea")

    if [ -n "$PIDS" ]; then
        # Kill the processes
        for pid in $PIDS; do
            kill -9 $pid
            if [ $? -eq 0 ]; then
                echo "Process with PID $pid killed successfully."
            else
                echo "Error killing process with PID $pid."
            fi
        done
    else
        echo "No processes found using port $PORT_TO_KILL."
    fi
else
    echo "lsof command not found. Please install lsof to use this script."
fi
