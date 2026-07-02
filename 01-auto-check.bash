#!/bin/bash
set -euo pipefail

docker exec roboops_ros_dev bash -lc '
  pkill -f "[m]ission_status_publisher" >/dev/null 2>&1 || true
  pkill -f "[m]ission_status_monitor" >/dev/null 2>&1 || true
'

docker exec roboops_ros_dev bash -lc '
  set -e
  source /opt/ros/humble/setup.bash
  cd /workspace/roboops-twin/ros2_ws
  source install/setup.bash
  echo "== ROS =="
  echo "ROS_DISTRO=$ROS_DISTRO"
  echo
  echo "== Build =="
  colcon build --packages-select roboops_day1
  source install/setup.bash
  echo
  echo "== One-shot communication check =="
  ros2 run roboops_day1 mission_status_monitor >/tmp/01_monitor.log 2>&1 &
  MON=$!
  ros2 run roboops_day1 mission_status_publisher >/tmp/01_publisher.log 2>&1 &
  PUB=$!
  sleep 4
  kill "$PUB" "$MON" >/dev/null 2>&1 || true
  echo "-- publisher --"
  cat /tmp/01_publisher.log
  echo "-- monitor --"
  cat /tmp/01_monitor.log
'
