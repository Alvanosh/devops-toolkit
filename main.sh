#!/bin/bash

#project :Devops server management toolkit

#Function:Display the application menu
source modules/system.sh
source modules/cpu.sh
source modules/users.sh
source modules/system.sh
source modules/services.sh
source modules/processes.sh
source modules/memory.sh
source modules/network.sh
source reports/health.sh
source modules/docker-monitoring.sh
show_menu()
{
    echo "========================================"
    echo "       DEVOPS SERVER MANAGEMENT TOOL"
    echo "========================================"
    echo "1. System information"
    echo "2. Cpu Monitoring"
    echo "3. Memory Monitoring"
    echo "4. Disk usage Monitoring"
    echo "5. Running Processes"
    echo "6. Network Informatoin"
    echo "7. Service Management"
    echo "8. User Management"
    echo "9. System Health Report"
    echo "10. Dcoker Monitoring"
    echo "11. exit"
        echo "========================================"
}

while true
do 
    show_menu
    read -p "Enter an number: " choice
    case "$choice" in 

        1)
            echo "System Information selected"
            system_info
            ;;

        2)
            echo "CPU Monitoring selected"
            cpu_monitor
            ;;

        3)
            echo "Memory Monitoring selected"
            memory_monitor
            ;;

        4)
            echo "Disk Monitoring selected"
            disk_monitor
            ;;

        5)
            echo "Running Processes selected"
            process_monitor
            ;;

        6)
            echo "Network Information selected"
            network_monitor
            ;;

        7)
            echo "Service Management selected"
            service_monitor
            
            ;;

        8)
            echo "User Management selected"
            user_management
            ;;

        9)
            echo "System Health Report selected"
            system_health_report
            ;;

        10) 
             echo "Docker-monitoring selected"
            docker_monitoring
            ;;



        11)    echo "Exiting DevOps Toolkit. Goodbye!"
            break
            ;;

        *)
            echo "Invalid choice! Please select between 1 and 10."
            ;;

    esac
done
