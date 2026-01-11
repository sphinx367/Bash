# Loop through all files (of ANY name/ext) in current directory (pwd)
# source: google

#!/bin/bash

# for FILE in *.sh - only bash scripts
for FILE in *.*
do
  echo "Processing file: $FILE"
done
