quietly set cmd [format "vlog -timescale 1ps/1ps +incdir+%s/environment_packages/lc3_prediction_pkg" $env(UVMF_VIP_LIBRARY_HOME)]
quietly set cmd [format "%s %s/environment_packages/lc3_prediction_pkg/lc3_prediction_pkg.sv" $cmd $env(UVMF_VIP_LIBRARY_HOME)]
eval $cmd
