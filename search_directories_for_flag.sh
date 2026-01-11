
#!/bin/bash

# source: Tryhackme, aka "nano_flag_hunt.sh"

# define directory to search for our flag
# make sure there's no "/" at end of directory entry - the "for" line has it already
# make sure there are NO spaces on EITHER side of "=" when setting variable="value" below

# directory="/var/log"
directory="/home/bryant/bash_files"

# request directory from user
# echo "what directory do you want to search?"
# read directory 

echo "directory is: $directory"

# define the flag/string to search (i.e.: searching *.log files for IOC)
# flag="thm-flag01-script"
flag="gold"

# request flag/string to search for
# echo "what string do you want to search the files in $directory for?"
# read flag


echo "Flag search in directory: $directory in progress..."

#  define loop to iterate over all the files with .log extension in the chosen directory

for file in "$directory"/*.log; do
 
# check if the file contains the flag/string sought...
# review grep -q .. "match"??
if grep -q "$flag" "$file"; then

# print filename (what does "basename" do??)
echo "Flag found in: $(basename "$file")"
fi
done

