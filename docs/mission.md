# RoboOps Twin Mission

## Objective

Build a portfolio product for a career shift into Physical AI / Robotics Validation / RoboOps roles within six months.

## Product

RoboOps Twin: a ROS 2-based robotics validation and operations platform for simulated mobile robots.

The product should demonstrate:

- Mission dispatch to robots
- ROS 2 / Nav2-based navigation
- Scenario-driven validation
- Fault injection
- rosbag2 recording and analysis
- Observability dashboards
- Failure report generation

## Positioning

The target is not robotics research from scratch. The target is a practical robotics platform engineer profile:

- Robotics Validation Engineer
- Robotics QA / Simulation Engineer
- Robot Deployment Engineer
- RoboOps Platform Engineer
- Physical AI Evaluation Engineer

## Learning Policy

Use project-first learning.

- Build small working parts first
- Use official docs as the primary reference
- Use books only as a backup reference
- Read papers only when they help design, metrics, or technical framing
- Keep Python as the main language
- Learn ROS 2 as the robotics system interface
- Add C++ later only in a small, focused ROS 2 node or plugin

## Initial Technical Stack

- Ubuntu
- Docker / Colima
- ROS 2 Humble
- Python / rclpy
- Nav2
- Gazebo
- rosbag2
- FastAPI
- pytest
- YAML
- Grafana / Prometheus later

## First Milestone

Run a ROS 2 environment locally and verify:

- `ros2 --version`
- `ros2 topic list`
- A Python publisher/subscriber example
- A simple workspace build with `colcon`

