#!/bin/bash
# source: tryhackme
# SHEBANG MUST BE 1ST LINE - or loop will fail 

# Defining/initializing variables
# (no errors here)
username=""
companyname=""
pin=""

# Defining the loop
# always a loop error, but loop is same as loop_script.sh

for i in {1..3}; 

# do line works same here or immediately following ";" on above "for" line
do

# Defining the conditional statements

if [ "$i" -eq 1 ]; then	
	echo "enter your name:"
	read username
elif [ "$i" -eq 2 ]; then
	echo "enter your company name:"
	read companyname
else	
	echo "enter your pin:"
	read pin
fi

done

# Checking if user entered correct details
if [ "$username" = "John" ] && [ "$companyname" = "Tryhackme" ] && [ "$pin" = "7385" ]; then 
	echo "Authentication successful. You can now access your locker, John"
else
	echo "Authentication denied"
fi
