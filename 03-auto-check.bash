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

  echo "== setup.py entry point =="
  sed -n "25,30p" src/roboops_day1/setup.py
  echo

  echo "== publisher main() =="
  sed -n "28,37p" src/roboops_day1/roboops_day1/mission_status_publisher.py
  echo

  echo "== publisher node setup =="
  sed -n "8,14p" src/roboops_day1/roboops_day1/mission_status_publisher.py
  echo

  echo "== publisher callback =="
  sed -n "15,25p" src/roboops_day1/roboops_day1/mission_status_publisher.py
  echo

  echo "== Start publisher =="
  ros2 run roboops_day1 mission_status_publisher >/tmp/03_publisher.log 2>&1 &
  PUB=$!
  sleep 3
  echo "publisher pid: $PUB"
  echo

  echo "== Topic echo sample =="
  timeout 4s ros2 topic echo /mission_status || true
  echo

  kill "$PUB" >/dev/null 2>&1 || true

  echo "== Publisher log =="
  tail -n 5 /tmp/03_publisher.log
  echo

  echo "== Expected code link =="
  echo "message.data in publish_status() is the same payload shown by ros2 topic echo."
'
