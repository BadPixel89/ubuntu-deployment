#!/bin/bash
#wget http://server/customise-image.sh -O customise-image.sh
#universe repo to get various apps
apt-add-repository universe
#create keyrings dir
mkdir -p /etc/apt/keyrings
#syncthing key
curl -L -o /etc/apt/keyrings/syncthing-archive-keyring.gpg https://syncthing.net/release-key.gpg
#mullvad key
curl -fsSLo /usr/share/keyrings/mullvad-keyring.asc https://repository.mullvad.net/deb/mullvad-keyring.asc
curl -L -o /etc/apt/keyrings/syncthing-archive-keyring.gpg https://syncthing.net/release-key.gpg
#add syncthing repo
echo "deb [signed-by=/etc/apt/keyrings/syncthing-archive-keyring.gpg] https://apt.syncthing.net/ syncthing stable-v2" | sudo tee /etc/apt/sources.list.d/syncthing.list
# Add Mullvad repo
echo "deb [signed-by=/usr/share/keyrings/mullvad-keyring.asc arch=$( dpkg --print-architecture )] https://repository.mullvad.net/deb/stable stable main" | sudo tee /etc/apt/sources.list.d/mullvad.list
# Install packages
apt update -y
apt install samba
apt install cifs-utils
apt install htop
apt install ffmpeg
apt install gcc
#packages that required keys installing
apt install syncthing
apt install mullvad-vpn

apt upgrade -y