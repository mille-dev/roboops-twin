# 01 セットアップ記録

Goal: get a working ROS 2 environment and run the first commands.

## Setup

- Install Docker Desktop 4.44.1 Intel
- Pull `ros:humble-ros-base-jammy`
- Run ROS 2 Humble in a Docker container
- Mount `/Users/lee/roboops-twin` into the container

## Verification

Inside the Ubuntu/ROS 2 environment:

```bash
ros2 --help
ros2 topic list
printenv | grep ROS
```

Completed:

```bash
ROS_DISTRO=humble
ROS_VERSION=2
ROS_PYTHON_VERSION=3
ros2 command: ok
ros2 topic list
```

Observed topics:

```text
/parameter_events
/rosout
```

## First Learning Target

Understand the minimum ROS 2 vocabulary:

- node
- topic
- package
- workspace
- colcon

## Output

Write down:

- What command started the environment
- What ROS 2 commands worked
- What failed
- What the next smallest task is

## Result

Created a first ROS 2 Python package:

```text
ros2_ws/src/roboops_day1
```

Nodes:

- `mission_status_publisher`
- `mission_status_monitor`

Verified topic communication:

```text
mission_id=M-0001;robot_id=amr_01;state=running;progress=10
mission_id=M-0002;robot_id=amr_01;state=running;progress=20
mission_id=M-0003;robot_id=amr_01;state=running;progress=30
mission_id=M-0004;robot_id=amr_01;state=running;progress=40
```

Next smallest task:

- Replace the plain `String` status format with a small structured mission status model.
- Add a launch file that starts publisher and monitor together.
- Add a short command reference for rebuilding and running the package.
