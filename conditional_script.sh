#!/bin/bash

echo "Please enter your name first:"
read name
if [ "$name" = "Stewart" ]; then
	echo "Welcome Stewart. Here is the secret: THM_Script"
elif [ "$name" = "Jane" ]; then
	echo "Hi, Jane!"
else
	echo "Sorry, you are not authorized to access the secret"
fi

