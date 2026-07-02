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

  echo "== Start publisher =="
  ros2 run roboops_day1 mission_status_publisher >/tmp/02_publisher.log 2>&1 &
  PUB=$!
  sleep 2
  echo "publisher pid: $PUB"
  echo

  echo "== Topic list =="
  ros2 topic list | sort
  echo

  echo "== Topic info =="
  ros2 topic info /mission_status
  echo

  echo "== Topic type =="
  ros2 topic type /mission_status
  echo

  echo "== Interface show =="
  ros2 interface show std_msgs/msg/String
  echo

  echo "== Topic echo sample =="
  timeout 4s ros2 topic echo /mission_status || true
  echo

  echo "== Topic hz sample =="
  timeout 5s ros2 topic hz /mission_status || true
  echo

  echo "== Start monitor =="
  ros2 run roboops_day1 mission_status_monitor >/tmp/02_monitor.log 2>&1 &
  MON=$!
  for _ in 1 2 3 4 5 6 7 8; do
    if ros2 topic info /mission_status | grep -q "Subscription count: 1"; then
      break
    fi
    sleep 1
  done
  ros2 topic info /mission_status
  echo

  kill "$PUB" "$MON" >/dev/null 2>&1 || true

  echo "== Publisher log =="
  tail -n 5 /tmp/02_publisher.log
  echo

  echo "== Monitor log =="
  tail -n 5 /tmp/02_monitor.log
'
