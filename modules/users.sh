#!/bin/bash
#Function:user management
user_management()
{

    echo "========================================"
    echo "           USER INFORMATION"
    echo "========================================"

    echo "Current Username       : $(whoami)"
    echo "User ID                : $(id -u)"
    echo "Group ID               : $(id -g)"
    echo "User Groups            : $(groups)"
    echo "Currently Logged Users : $(who)"
    echo "Total System Users     : $(getent passwd | wc -l)"
    echo "Recent Login           : $(last -n 1 -F | head -n 1)"
    echo "Home Directory         : $HOME"
    echo "Default Shell          : $SHELL"

    echo "========================================"
}