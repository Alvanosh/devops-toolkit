#!/bin/bash

# Function: Display Process Information

process_monitor() {

    echo "========================================"
    echo "         PROCESS MONITORING"
    echo "========================================"

    echo "Current User          : $(whoami)"
    echo "Total Running Processes : $(ps -e --no-headers | wc -l)"
    echo "----------------------------------------"

    echo "Top 5 CPU Consuming Processes:"
    ps -eo pid,comm,%cpu --sort=-%cpu | head -n 6

    echo "----------------------------------------"

    echo "Top 5 Memory Consuming Processes:"
    ps -eo pid,comm,%mem --sort=-%mem | head -n 6

    echo "----------------------------------------"

    echo "Currently Running Processes:"
    ps -eo pid,comm,stat

    echo "========================================"
}