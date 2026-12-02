
#!/bin/bash

# Function: Docker Monitoring

docker_monitoring() {

    echo "========================================"
    echo "          DOCKER MONITORING"
    echo "========================================"

    # Check whether Docker is installed
    if ! command -v docker &> /dev/null; then
        echo "Docker is not installed!"
        return 1
    fi

    # Check Docker service status
    if ! systemctl is-active --quiet docker; then
        echo "Docker service is not running!"
        return 1
    fi

    echo "Docker Status       : Running"
    echo "Docker Version      : $(docker --version)"

    echo ""
    echo "----- Running Containers -----"
    docker ps

    echo ""
    echo "----- All Containers -----"
    docker ps -a

    echo ""
    echo "----- Docker Resource Usage -----"
    docker stats --no-stream

    echo ""
    echo "========================================"
    echo "       DOCKER MONITORING COMPLETED"
    echo "========================================"
}
