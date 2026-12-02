#!/bin/bash

# Function: Display Network Information

network_monitor() {

    # Collect network information
    hostname=$(hostname)

    ip_address=$(hostname -I | awk '{print $1}')

    interfaces=$(ip -br link | awk '{print $1}')

    mac_address=$(ip link show | awk '/link\/ether/ {print $2; exit}')

    gateway=$(ip route | awk '/default/ {print $3; exit}')

    dns_server=$(awk '/^nameserver/ {print $2; exit}' /etc/resolv.conf)

    # Check internet connectivity
    if ping -c 1 -W 2 8.8.8.8 > /dev/null 2>&1; then
        connectivity="Connected"
    else
        connectivity="Not Connected"
    fi

    # Display network information
    echo "========================================"
    echo "          NETWORK MONITORING"
    echo "========================================"

    echo "Hostname          : $hostname"
    echo "IP Address        : ${ip_address:-Not Available}"
    echo "Network Interface : ${interfaces:-Not Available}"
    echo "MAC Address       : ${mac_address:-Not Available}"
    echo "Default Gateway  : ${gateway:-Not Available}"
    echo "DNS Server        : ${dns_server:-Not Available}"
    echo "Internet Status   : $connectivity"

    echo "========================================"
}