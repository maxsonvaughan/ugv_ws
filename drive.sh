#!/bin/bash
# Drive the simulated rover with the keyboard: i=forward j/l=turn ,=back k=stop
source /opt/ros/humble/setup.bash
ros2 run teleop_twist_keyboard teleop_twist_keyboard
