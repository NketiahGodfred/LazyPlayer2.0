#!/bin/bash

echo ""
echo ""
echo -e "\033[1;32m-------- created by Nketiah - Godfred ----------- \033[0m"
sleep 1.5

# stabilize_shell() {
    guake --hide
    sleep 0.1
    xdotool key Control+u
    sleep 0.2   
    xdotool type "script /dev/null -qc /bin/bash"
    xdotool key Return
    sleep 0.5
    xdotool key Control+z
    sleep 0.3
    xdotool type "stty raw -echo;fg"  # Set terminal to raw mode without echo
    xdotool key Return
    sleep 0.3
  #  xdotool type "fg"  # Bring the background job to the foreground
   # xdotool key Return
    
    xdotool type "export TERM=xterm"  # Use xterm-256color for better compatibility
    xdotool key Return
    # xdotool type "reset"
    # xdotool key Return
    xdotool type "stty rows 30 cols 150"
    xdotool key Return
    # sleep 0.3
    xdotool type "clear"
    xdotool key Return


# }
