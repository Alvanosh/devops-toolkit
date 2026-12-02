#!/bin/bash

# Function: Monitor Memory Information

memory_monitor() {

    # Collect RAM information (MB)
    total_ram=$(free -m | awk '/^Mem:/ {print $2}')
    used_ram=$(free -m | awk '/^Mem:/ {print $3}')
    free_ram=$(free -m | awk '/^Mem:/ {print $4}')
    available_ram=$(free -m | awk '/^Mem:/ {print $7}')

    # Calculate RAM usage percentage
    if [ "$total_ram" -gt 0 ]; then
        ram_usage=$(( used_ram * 100 / total_ram ))
    else
        ram_usage=0
    fi

    # Collect Swap information (MB)
    total_swap=$(free -m | awk '/^Swap:/ {print $2}')
    used_swap=$(free -m | awk '/^Swap:/ {print $3}')
    free_swap=$(free -m | awk '/^Swap:/ {print $4}')

    # Display memory information
    echo "========================================"
    echo "          MEMORY MONITORING"
    echo "========================================"

    echo "Total RAM       : $total_ram MB"
    echo "Used RAM        : $used_ram MB"
    echo "Free RAM        : $free_ram MB"
    echo "Available RAM   : $available_ram MB"
    echo "RAM Usage       : $ram_usage%"

    echo "----------------------------------------"

    echo "Total Swap      : $total_swap MB"
    echo "Used Swap       : $used_swap MB"
    echo "Free Swap       : $free_swap MB"

    echo "========================================"
}