#!/bin/bash

thisjob=1

# Use Bash globbing instead of ls | grep
pushd INPUT
for filepath in ../RESTART/ocean_restarts."$thisjob"/*MOM.res*; do
  # Skip if no files are found
  [ -f "$filepath" ] || continue
    
  # Extract just the filename from the path
  f=$(basename "$filepath")
		  
  echo "$f"
  filelinked="MOM.res${f#*MOM.res}"
  echo "$filelinked"
		        
  ln -sf "$filepath" "$filelinked"
done
popd
