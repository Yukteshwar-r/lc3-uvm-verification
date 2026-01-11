#!/bin/bash
# Edit fix_filelist.sh file in sim folder according to your environment
# Make changes according to your environment and then source this file before sourcing regress.sh

# Initialize the environment modules system
source /etc/profile.d/modules.sh

module load questa
export UVMF_HOME=${UVMF_HOME:-$PWD/../../../../UVMF_2023.4_2}
export QUESTA_HOME=/mnt/apps/public/COE/mg_apps/questa2025.1_1/questasim
export PATH="$QUESTA_HOME/bin:$PATH"
