#!/bin/sh

# Copy the Rapid7 agent install package to your source:
curl -O https://s3.amazonaws.com/com.rapid7.razor.public/endpoint/agent/latest/linux/x86_64/agent_control_latest.sh

# Make the script executable:
chmod +x agent_control_latest.sh

# Install the Rapid7 agent for Ubuntu:
sudo ./agent_control_latest.sh install_start --token "$RAPID7_TOKEN"

# Check if the Rapid7 agent is running:
sudo ./agent_control_latest.sh status
