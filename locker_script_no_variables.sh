
#source: tryhackme.com
#Defining the interpreter

#!/bin/bash

#Defining/initializing variables

# username = ""
# companyname = ""
# pin = ""

#Enter data:

echo "enter your name:"
read username

echo "enter your company name:"
read companyname
	
echo "enter your pin:"
read pin


#Checking if user entered correct details
if [ "$username" = "John" ] && [ "$companyname" = "Tryhackme" ] && [ "$pin" = "7385" ]; then 
	echo "Authentication successful. You can now access your locker, John"
else
	echo "Authentication denied"
fi
