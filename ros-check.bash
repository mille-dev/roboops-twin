#!/bin/bash
set -eo pipefail

source /opt/ros/humble/setup.bash

echo "ROS_DISTRO=${ROS_DISTRO:-}"
echo "ROS_VERSION=${ROS_VERSION:-}"
echo "ROS_PYTHON_VERSION=${ROS_PYTHON_VERSION:-}"
ros2 --help >/tmp/ros2_help.txt
echo "ros2 command: ok"
ros2 topic list
