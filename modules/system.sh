#!/bin/bash
system_info(){
    echo "========================================"
        echo "       SYSTEM INFORMATION             "
    echo "========================================"
echo "Hostname is         :$(hostname)"
echo "Username is         :$(whoami)"
echo "Operating system    :$(source /etc/os-release && echo "$PRETTY_NAME")"
echo "Kernal version      :$(uname -r)"
echo "Architeture         :$(uname -m)"
echo "Current_dir         :$(pwd)"
echo "System uptime        :$(uptime -p)"
}