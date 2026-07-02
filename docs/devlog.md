# RoboOps Twin Devlog

## 2026-07-01

Started the project.

Local machine:

- macOS 13.7.8
- Intel x86_64 MacBook Pro
- Intel Core i7, 2 cores
- 16 GB RAM
- About 379 GB free disk space

Environment decision:

- Tried Colima first, but the default VM mode was unstable on Intel macOS 13.
- Tried qemu-based Colima, but Homebrew qemu dependencies required long source builds and failed on a p11-kit test timeout.
- Installed Docker Desktop 4.44.1 Intel from Docker's official older release link because the current Homebrew cask requires macOS Sonoma or later.
- Docker Desktop is now working with Docker Engine 28.3.2.
- The full AI Robot Book Docker image pull was too slow for 01, so the first working environment uses `ros:humble-ros-base-jammy`.
- The AI Robot Book image can be retried later when a desktop/VNC environment is needed.

Learning decision:

- No book-first learning.
- Build first, read official docs when blocked, use papers only for design and evaluation framing.

Next actions:

- Continue from the lightweight ROS 2 Humble container.
- Learn node/topic/package/workspace/colcon using the `roboops_day1` package.
- Revisit VNC/Gazebo desktop setup after the ROS 2 CLI basics are stable.

01 result:

- Pulled `ros:humble-ros-base-jammy`.
- Verified `ROS_DISTRO=humble`.
- Verified `ros2 topic list`.
- Created `ros2_ws/src/roboops_day1`.
- Built the package with `colcon build --packages-select roboops_day1`.
- Implemented `mission_status_publisher`.
- Implemented `mission_status_monitor`.
- Confirmed publisher/subscriber communication on the `mission_status` topic.

02 result:

- Added `docs/02-topic-tools.md`.
- Added `02-auto-check.bash`.
- Verified `ros2 topic list`, `ros2 topic info`, `ros2 topic type`, `ros2 interface show`, `ros2 topic echo`, and `ros2 topic hz`.
- Confirmed the expected topic graph:
  - `Publisher count: 1`
  - `Subscription count: 1`

03 result:

- Added `docs/03-read-and-change-python.md`.
- Added `03-auto-check.bash`.
- Verified `03-auto-check.bash`.
- Focus: connect `ros2 run` output to Python code, then change one string line and verify the topic payload changes.
