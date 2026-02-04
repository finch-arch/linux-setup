# =====================================================
# Robotics Dev Environment
# ROS 2 Jazzy + Isaac Sim + Docker helpers
# =====================================================

# -------- ROS --------
export ROS_DISTRO=jazzy
source /opt/ros/jazzy/setup.bash

# -------- RMW --------
export RMW_IMPLEMENTATION=rmw_cyclonedds_cpp
# export RMW_IMPLEMENTATION=rmw_fastrtps_cpp

# -------- Isaac Sim --------
export ISAAC_SIM_PATH="$HOME/isaac/isaacsim"

# Add Isaac ROS bridge libs safely (avoid duplicates)
case ":$LD_LIBRARY_PATH:" in
  *":$ISAAC_SIM_PATH/exts/isaacsim.ros2.bridge/jazzy/lib:"*) ;;
  *) export LD_LIBRARY_PATH="$LD_LIBRARY_PATH:$ISAAC_SIM_PATH/exts/isaacsim.ros2.bridge/jazzy/lib" ;;
esac

# -------- Aliases --------
alias o='xdg-open .'
alias ssn='sudo shutdown now'
alias e='exit'
alias c='clear'
alias ll='ls -alF'
alias f='vim ~/.bashrc'

# Isaac Sim launcher
alias i="$ISAAC_SIM_PATH/_build/linux-x86_64/release/isaac-sim.sh"

# Byobu terminal setup
alias a="$HOME/scripts/chotu/byobu/byobu_terminal_setup.sh"

# Enter running ROS Docker container
alias nir='docker exec -it ros_ws_docker /bin/bash -c "source /opt/ros/$ROS_DISTRO/setup.bash && exec bash"'

