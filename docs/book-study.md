# Book Study Notes

Use the current Docker-based Ubuntu/ROS 2 environment for the book's ROS basics.

## Current Environment

- Ubuntu 22.04.5 LTS
- ROS 2 Humble
- Python ROS client library available through the ROS image
- `ros2` available
- `colcon` available

This is enough for terminal-based ROS 2 basics:

- ROS 2 commands
- workspace
- package
- node
- topic
- publisher/subscriber
- service
- action
- launch
- parameters
- rosbag2 basics

## Start

```bash
cd /Users/lee/roboops-twin
./start-ros-dev.bash
./enter-ros-dev.bash
```

Inside the container:

```bash
source /opt/ros/humble/setup.bash
```

Check:

```bash
ros2 topic list
ros2 node list
colcon --help
```

## Workspace

The working ROS 2 workspace is:

```text
/workspace/roboops-twin/ros2_ws
```

From the Mac side, the same files are here:

```text
/Users/lee/roboops-twin/ros2_ws
```

## Build

```bash
cd /workspace/roboops-twin/ros2_ws
source /opt/ros/humble/setup.bash
colcon build
source install/setup.bash
```

## Important Limitation

This is not a full Ubuntu desktop. It is a terminal-first Ubuntu container.

Good fit:

- Book chapters focused on ROS 2 CLI and Python code
- Small Python nodes
- `colcon build`
- topic/service/action/launch basics

Poor fit:

- RViz
- Gazebo
- VSCodium in the container
- Browser-based Ubuntu desktop

For GUI chapters, retry the AI Robot Book VNC image later:

```text
airobotbook/ros2-desktop-ai-robot-book-humble:latest
```

