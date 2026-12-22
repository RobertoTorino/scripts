#!/bin/sh


# Copy the Falcon sensor installer package to your source:
aws s3 cp s3://cs-falcon-installers-repository-prod-034859948244-cf/sensors/latest/linux/ubuntu/14-16-18-20-22/falcon_sensor_latest.deb .

# Install the Falcon sensor for Ubuntu:
sudo dpkg -i falcon_sensor_latest.deb

# Configure the Falcon sensor parameters:
sudo /opt/CrowdStrike/falconctl -s --cid="$CROWDSTRIKE_CID" --tags="mutable"

# Verify configured parameters are set:
sudo /opt/CrowdStrike/falconctl -g --cid --tags

# Start the Falcon sensor and check if the sensor process is running:
sudo systemctl start falcon-sensor
systemctl status falcon-sensor
