#!/bin/sh

PORT_TO_KILL=9034

# Check if lsof command is available
if command -v lsof >/dev/null 2>&1; then
    # Use lsof to find processes using the specified port
    pids=$(lsof -ti :$PORT_TO_KILL | tr '\n' ' ')

    if [ -n "$pids" ]; then
        # Kill the processes
        for pid in $pids; do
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
