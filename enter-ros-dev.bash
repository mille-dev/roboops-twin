#!/bin/bash
set -euo pipefail

CONTAINER_NAME=roboops_ros_dev

if ! docker ps --format '{{.Names}}' | grep -qx "$CONTAINER_NAME"; then
  echo "$CONTAINER_NAME is not running. Start it with ./start-ros-dev.bash"
  exit 1
fi

docker exec -it "$CONTAINER_NAME" bash

