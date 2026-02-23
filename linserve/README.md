# Tiny golang file server to facilitate file transfers during Ubuntu install process

Specify the folder and port to use with the following arguments:

    linserve -path /directory/to/serve -port 1988

Default is current working directory and port 80 

Be aware if you run as a scheduled task or crontab you will by default be serving System32 in windows and the user's home directory in linux
use the following to use the root's crontab

sudo crontab -e 

then speicify filepath to serve in that file with the following (in this case I'm serving a folder at root of the drive called /fileserver)

@reboot /fileserver/linserve -path /fileserver

on a windows server you will need to specify the path in the arguments section of the actions