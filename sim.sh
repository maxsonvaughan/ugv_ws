#!/bin/bash
# Build and launch the UGV Rover Gazebo simulator (Codespaces).
cd "$(dirname "$0")"
source /opt/ros/humble/setup.bash
# stop any simulator left running from an earlier try (a second gzserver exits with code 255)
pkill -f gzserver 2>/dev/null; pkill -f gzclient 2>/dev/null; sleep 1
export DISPLAY=:1
export LIBGL_ALWAYS_SOFTWARE=1
export UGV_MODEL=ugv_rover
if ! ros2 pkg prefix gazebo_ros >/dev/null 2>&1 || ! ros2 pkg prefix joint_state_publisher_gui >/dev/null 2>&1; then
  echo ">>> Installing Gazebo ROS plugins (first time only)..."
  apt-get update -qq && apt-get install -y -qq ros-humble-gazebo-ros-pkgs ros-humble-teleop-twist-keyboard ros-humble-joint-state-publisher-gui ros-humble-joint-state-publisher ros-humble-robot-state-publisher ros-humble-xacro
fi
if [ ! -d install/ugv_gazebo ]; then
  echo ">>> Building rover packages (first time only)..."
  colcon build --packages-select ugv_description ugv_gazebo || { echo "BUILD FAILED - copy the lines above to Claude"; exit 1; }
fi
source install/setup.bash
[ -f /usr/share/gazebo/setup.sh ] && source /usr/share/gazebo/setup.sh
# let Gazebo find the rover's world and model files
export GAZEBO_MODEL_PATH="$PWD/install/ugv_gazebo/share/ugv_gazebo/models:$GAZEBO_MODEL_PATH"
echo ">>> Launching Gazebo. Open the Ports tab -> 6080 -> Connect (password: vscode)."
ros2 launch ugv_gazebo bringup.launch.py
