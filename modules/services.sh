#!/bin/bash
#Service management
service_monitor() {

    echo "========================================"
    echo "          SERVICE MONITORING"
    echo "========================================"

    echo "Total Services       : $(systemctl list-units --type=service --all --no-legend | wc -l)"

    echo "Running Services     : $(systemctl list-units --type=service --state=running --no-legend | wc -l)"

    echo "Failed Services      : $(systemctl list-units --type=service --state=failed --no-legend | wc -l)"

    echo "----------------------------------------"

    echo "Running Services:"
    systemctl list-units --type=service --state=running --no-pager

    echo "----------------------------------------"

    echo "Failed Services:"
    systemctl --failed --type=service --no-pager

    echo "========================================"
}