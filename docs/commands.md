# Commands

## Docker

Check Docker Desktop:

```bash
docker version
docker compose version
```

## ROS 2 Base Container

Start a persistent ROS 2 development container:

```bash
cd /Users/lee/roboops-twin
./start-ros-dev.bash
```

Enter the development container:

```bash
cd /Users/lee/roboops-twin
./enter-ros-dev.bash
```

Open an interactive ROS 2 Humble shell:

```bash
cd /Users/lee/roboops-twin
./run-ros-base.bash
```

Run a one-shot ROS 2 environment check:

```bash
cd /Users/lee/roboops-twin
docker run --rm \
  -v /Users/lee/roboops-twin:/workspace/roboops-twin \
  -w /workspace/roboops-twin \
  ros:humble-ros-base-jammy \
  bash ./ros-check.bash
```

## Build 01 Package

```bash
cd /Users/lee/roboops-twin
docker run --rm \
  -v /Users/lee/roboops-twin:/workspace/roboops-twin \
  -w /workspace/roboops-twin/ros2_ws \
  ros:humble-ros-base-jammy \
  bash -lc 'source /opt/ros/humble/setup.bash; colcon build --packages-select roboops_day1'
```

## Run 01 Nodes

01 guided lesson:

```bash
open /Users/lee/roboops-twin/docs/01-node-topic.md
```

01 automatic check:

```bash
cd /Users/lee/roboops-twin
./01-auto-check.bash
```

In terminal 1:

```bash
cd /Users/lee/roboops-twin
./start-ros-dev.bash
./enter-ros-dev.bash
source /opt/ros/humble/setup.bash
cd ros2_ws
source install/setup.bash
ros2 run roboops_day1 mission_status_publisher
```

In terminal 2:

```bash
cd /Users/lee/roboops-twin
./enter-ros-dev.bash
source /opt/ros/humble/setup.bash
cd ros2_ws
source install/setup.bash
ros2 run roboops_day1 mission_status_monitor
```

In terminal 3:

```bash
cd /Users/lee/roboops-twin
./enter-ros-dev.bash
source /opt/ros/humble/setup.bash
cd ros2_ws
source install/setup.bash
ros2 topic info /mission_status
```

## Run 02 Topic Tools

02 guided lesson:

```bash
open /Users/lee/roboops-twin/docs/02-topic-tools.md
```

02 automatic check:

```bash
cd /Users/lee/roboops-twin
./02-auto-check.bash
```

## Run 03 Python Reading

03 guided lesson:

```bash
open /Users/lee/roboops-twin/docs/03-read-and-change-python.md
```

03 automatic check:

```bash
cd /Users/lee/roboops-twin
./03-auto-check.bash
```
