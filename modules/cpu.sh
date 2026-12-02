#!/bin/bash
#Funtion to monitor usage
cpu_monitor()
{
     # Display CPU information
    echo "========================================"
    echo "             CPU MONITORING"
    echo "========================================"
    echo "Cpu model         :$(lscpu | grep "Model name" | head -n 1 | cut -d ':' -f 2 | xargs)"
    echo "Cpu cores         :$(nproc)"
    echo "Architeture       :$(uname -m)"
    echo "Cpu Usage         :$(top -bn1 | grep "%Cpu(s)" | awk '{print $2}')"
    echo "Load Average      :$(uptime | awk -F'load average:' '{print $2}')"
        echo "========================================"



}