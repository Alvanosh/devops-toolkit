#!/bin/bash

# Function: Display Disk Information
disk_monitor() {

    echo "========================================"
    echo "          DISK MONITORING"
    echo "========================================"

    echo "Disk Usage Information:"
    df -h

    echo "----------------------------------------"

    echo "Disk Partitions:"
    lsblk

    echo "----------------------------------------"

    echo "Root Partition Usage:"
    df -h /

    echo "----------------------------------------"

    echo "Current Directory Size:"
    du -sh .

    echo "========================================"
}