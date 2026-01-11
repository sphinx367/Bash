# source: Linux Basics for Hackers

#!/bin/bash

# advanced scanner: specify IP range and port to scan for

echo "enter starting IP address:"
read FirstIP

echo "enter last octet of last IP address:"
read LastOctetIP

echo "enter port number to scan for:"
read port

nmap -sT $FirstIP-$LastOctetIP -p $port >/dev/null -oG MySQLscan
# no spaces between $FirstIP, "-", and $LastOctetIP
# nmap -sT 192.168.12.0/24 -p 3306 >/dev/null -oG MySQLscan
# 192.168.12.x/24 is my home NW;  *244 Linux, *230 Win10, def GW 192.168.12.1, SN mask 255.255.255.0


cat MySQLscan | grep open > MySQLscan2
# >  create/overwrite    >> create/append

cat MySQLscan2

# try port 80! one "open", def GW, printed to screen; other hosts up w/80 all closed (cell, Linux, Win 10)
