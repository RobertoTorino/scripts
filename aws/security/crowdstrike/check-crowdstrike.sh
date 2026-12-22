#!/bin/zsh

# To confirm the sensor is running, run the following command in terminal:

# windows
sc query CSFalconService
sc query csagent

# ec2
ps -e | grep falcon-sensor
sudo /opt/CrowdStrike/falconctl -g --version
sudo systemctl status falcon-sensor

# mac:
sudo /Applications/Falcon.app/Contents/Resources/falconctl stats agent_info
