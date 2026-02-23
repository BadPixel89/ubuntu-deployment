#!/bin/bash
# this is done in a separate script because snap installs fail in the virtualised environment created 
# by Cubic iso editor
sudo snap install -y authd-msentraid
sudo mkdir -p /etc/authd/brokers.d/
sudo cp /snap/authd-msentraid/current/conf/authd/msentraid.conf /etc/authd/brokers.d/
# add in our details (this is per org, also don't push these to the repo with the secrets in)
sudo sed -i "s/<CLIENT_ID>/<actual client id here>/" /var/snap/authd-msentraid/current/broker.conf
sudo sed -i "s/<ISSUER_ID>/<actual tenant id here>/" /var/snap/authd-msentraid/current/broker.conf
sudo systemctl restart authd
#enforce updating apps 
sudo snap restart authd-msentraid
sudo apt update -y && sudo apt upgrade -y
sudo rm -- /usr/share/applications/configure-authd.desktop
sudo rm -- $0 #this is the current script
sudo reboot