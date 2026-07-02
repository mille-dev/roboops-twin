#!/bin/bash
set -euo pipefail

CONTAINER_NAME=roboops_ros_dev

if docker ps --format '{{.Names}}' | grep -qx "$CONTAINER_NAME"; then
  echo "$CONTAINER_NAME is already running."
  exit 0
fi

if docker ps -a --format '{{.Names}}' | grep -qx "$CONTAINER_NAME"; then
  docker start "$CONTAINER_NAME"
  exit 0
fi

docker run -d \
  --name "$CONTAINER_NAME" \
  --hostname roboops-ros-dev \
  -v "$(pwd)":/workspace/roboops-twin \
  -w /workspace/roboops-twin \
  ros:humble-ros-base-jammy \
  sleep infinity

