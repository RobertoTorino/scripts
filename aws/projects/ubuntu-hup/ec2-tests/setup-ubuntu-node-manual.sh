#!/bin/bash
# Base script when creating a custom Ubuntu AMI
# Uncomment set -x for debug
# set -x
# Create a new file: sudo nano setup-ubuntu-node.sh
# Change the permissions: sudo chmod +x setup-ubuntu-node.sh
# Run with: sudo ./setup-ubuntu-node.sh

# Set non-interactive mode for package installation
export DEBIAN_FRONTEND=noninteractive

# Update and upgrade the system
echo "Updating and upgrading the system."
sudo apt-get update -y && sudo apt-get upgrade -y

# Make sure SSH runs at boot
sudo systemctl enable ssh

# Install or update AWS CLIv2
echo "Installing or updating AWS CLI v2."
if command -v aws &>/dev/null; then
  installed_version=$(aws --version 2>&1 | awk '{print $1}' | cut -d/ -f2)
  echo "AWS CLI is already installed (v$installed_version)."
else
  echo "Installing AWS CLI with snap for the first time."
  sudo snap install aws-cli --classic
fi
sudo snap list aws-cli
aws --version

# Install Crowdstrike Falcon Sensor
echo "Installing Crowdstrike Falcon Sensor."
if systemctl is-active --quiet falcon-sensor; then
    echo "Crowdstrike Falcon Sensor is already installed and running."
else
    aws s3 cp s3://cs-falcon-installers-repository-prod-034859948244-cf/sensors/latest/linux/ubuntu/16-18-20-22-24/falcon_sensor_latest.deb .
    sudo dpkg -i falcon_sensor_latest.deb
    sudo /opt/CrowdStrike/falconctl -s --cid="$CROWDSTRIKE_CID" --tags="mutable"
    sudo /opt/CrowdStrike/falconctl -g --cid --tags
    sudo systemctl start falcon-sensor
    rm falcon_sensor_latest.deb
fi

# Install Rapid7 Agent
echo "Installing Rapid7 Agent."
if systemctl is-active ir_agent >/dev/null 2>&1; then
    echo "Rapid7 Agent is already installed and running."
else
    curl -O https://s3.amazonaws.com/com.rapid7.razor.public/endpoint/agent/latest/linux/x86_64/agent_control_latest.sh
    chmod +x agent_control_latest.sh
    sudo ./agent_control_latest.sh install_start --token "$RAPID7_TOKEN"
    rm agent_control_latest.sh
fi

# Install AWS CloudWatch Agent
echo "Installing AWS CloudWatch Agent."
if command -v amazon-cloudwatch-agent-ctl &>/dev/null; then
    echo "AWS CloudWatch Agent is already installed."
else
    sudo apt-get install -y unzip curl wget
    wget https://s3.amazonaws.com/amazoncloudwatch-agent/ubuntu/amd64/latest/amazon-cloudwatch-agent.deb
    sudo dpkg -i -E ./amazon-cloudwatch-agent.deb
    sudo apt-get install -f -y
    sudo /opt/aws/amazon-cloudwatch-agent/bin/amazon-cloudwatch-agent-ctl -a fetch-config -m ec2 -c ssm:AmazonCloudWatch-linux
    sudo systemctl enable amazon-cloudwatch-agent
    rm amazon-cloudwatch-agent.deb
fi
sudo /opt/aws/amazon-cloudwatch-agent/bin/amazon-cloudwatch-agent-ctl -a status || sudo systemctl restart amazon-cloudwatch-agent

# Verify SSM Agent
echo "Verifying SSM Agent."
if ! systemctl is-active --quiet snap.amazon-ssm-agent.amazon-ssm-agent.service; then
    echo "SSM Agent is not active. Starting."
    sudo snap start amazon-ssm-agent
fi
sudo snap list amazon-ssm-agent

# Shutdown the instance
echo "Setup complete. Instance not shut down."
echo "Before creating a custom AMI shut down the system!"

# Optional reboot
read -p "Reboot required? (y/n): " reboot_response
if [[ $reboot_response == "y" || $reboot_response == "Y" ]]; then
    echo "Setup complete. Instance will be rebooted!"
    echo "Rebooting the system now, connections will be lost!"
    sudo reboot
    exit 0
else
    echo "System will NOT be rebooted!"
fi
