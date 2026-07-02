#!/bin/bash
set -euo pipefail

docker run --rm -it \
  --hostname roboops-ros-base \
  -v "$(pwd)":/workspace/roboops-twin \
  -w /workspace/roboops-twin \
  ros:humble-ros-base-jammy \
  bash
