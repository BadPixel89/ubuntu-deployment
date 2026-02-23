#!/bin/bash
# THIS SCRIPT IS MEANT TO BE RUN IN THE CUBIC VIRTUAL environment
# IT CUSOMISES THE IMAGE TO HAVE THE REQUIRED APPS AND REPOS
# install gpg to dearmor the Microsoft key
apt install -y gpg 
# download and install microsoft keys
wget https://packages.microsoft.com/keys/microsoft.asc -O /tmp/packages.microsoft.asc
cat /tmp/packages.microsoft.asc | sudo tee /etc/apt/trusted.gpg.d/packages.microsoft.asc
cat /tmp/packages.microsoft.asc | gpg --yes --dearmor > /tmp/packages.microsoft.gpg
install -o root -g root -m 644 /tmp/packages.microsoft.gpg /usr/share/keyrings/
# add microsoft repos
sh -c 'echo "deb [arch=amd64 signed-by=/usr/share/keyrings/packages.microsoft.gpg] https://packages.microsoft.com/ubuntu/$(lsb_release -rs)/prod $(lsb_release -cs) main" >> /etc/apt/sources.list.d/microsoft-ubuntu-$(lsb_release -cs)-prod.list'
add-apt-repository -y "deb [arch=amd64] https://packages.microsoft.com/repos/edge stable main"
#add authd repo
add-apt-repository -y ppa:ubuntu-enterprise-desktop/authd
apt update -y
#install edge, intune, authd - required for entra join
apt install -y intune-portal microsoft-edge-stable authd
# once installed edge adds duplicate of its app source in an archive file which causes apt to throw errors
rm /etc/apt/sources.list.d/archive_uri-https_packages_microsoft_com_repos_edge-noble.list
#install some additional basic utils
apt install -y curl htop
apt upgrade -y
# download script to intall authd (snap packages cannot be installed in the virtual environment)
# placed in /usr/share becuase /tmp seems to get cleaned out on first boot
wget http:/<webserver>/configure-authd.sh -O /usr/share/configure-authd.sh && chmod +x /usr/share/configure-authd.sh
wget http:/<webserver>/configure-authd.desktop -O /usr/share/applications/configure-authd.desktop && chmod +x /usr/share/applications/configure-authd.desktop