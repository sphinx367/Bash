# source: Linux Basics for Hackers

#!/bin/bash

# this script finds hosts with MySQL (port 3306) installed

nmap -sT 192.168.12.0/24 -p 3306 >/dev/null -oG MySQLscan
# 192.168.12.x/24 is my home NW;  *244 Linux, *230 Win10, def GW 192.168.12.1, SN mask 255.255.255.0
# nmap <typoe of scan><target IP><optionally, target port>
# >/dev/null  don't write output to screen
# -oG   "grep-able" format

cat MySQLscan | grep open > MySQLscan2
# >  create/overwrite    >> create/append
# filter lines with "open" in them to MySQLscan2, file NOT created if no "open" lines...

cat MySQLscan2
# display ...scan2 file to screen, no "open" lines, nothing written to screen


