#!/bin/bash
# Script to add lc3_prediction_pkg to top.qf file list if missing

QFILE="top.qf"
PREDICTION_INC="+incdir+/mnt/ncsudrive/v/vsagar/748_UVM/team/24nov/ece748_proj3-main/additional_src/lc3_prediction_pkg"
PREDICTION_FILE="/mnt/ncsudrive/v/vsagar/748_UVM/team/24nov/ece748_proj3-main/additional_src/lc3_prediction_pkg/lc3_prediction_pkg.sv"

# Check if prediction package is already in the file
if ! grep -q "additional_src/lc3_prediction_pkg" "$QFILE" 2>/dev/null; then
    echo "Adding lc3_prediction_pkg to $QFILE..."
    
    # Add include directory before source files section
    sed -i.bak '/^\/\/ \*\*\*\*\*\*\*\*\*\* Source files/i\
// From custom lc3_prediction_pkg\
  '"$PREDICTION_INC"'
' "$QFILE"
    
    # Add source file before environment packages
    sed -i.bak '/^\/\/ From.*environment_packages\/fetch_env_pkg/i\
// From custom lc3_prediction_pkg\
  '"$PREDICTION_FILE"'\
' "$QFILE"
    
    rm -f "$QFILE.bak"
    echo "Added lc3_prediction_pkg to file list"
fi




