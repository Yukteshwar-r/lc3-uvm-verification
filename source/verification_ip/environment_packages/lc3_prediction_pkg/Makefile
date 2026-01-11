lc3_prediction_ENV_PKG ?= \
	$(UVMF_VIP_LIBRARY_HOME)/environment_packages/lc3_prediction_pkg/lc3_prediction_pkg.sv

COMP_lc3_prediction_PKG_TGT_0 = q_comp_lc3_prediction_pkg
COMP_lc3_prediction_PKG_TGT_1 = v_comp_lc3_prediction_pkg
COMP_lc3_prediction_PKG_TGT = $(COMP_lc3_prediction_PKG_TGT_$(USE_VELOCE))

comp_lc3_prediction_pkg: $(COMP_lc3_prediction_PKG_TGT)

q_comp_lc3_prediction_pkg:
	$(HVL_COMP_CMD) +incdir+$(UVMF_VIP_LIBRARY_HOME)/environment_packages/lc3_prediction_pkg $(lc3_prediction_ENV_PKG)

v_comp_lc3_prediction_pkg: q_comp_lc3_prediction_pkg
	$(VELANALYZE_HVL_CMD) +incdir+$(UVMF_VIP_LIBRARY_HOME)/environment_packages/lc3_prediction_pkg $(lc3_prediction_ENV_PKG)


ifeq ($(MTI_VCO_MODE),64)
  GCC_COMP_ARCH = -m64
else
  GCC_COMP_ARCH = -m32
endif

export lc3_prediction_ENV_DPI_SRC ?= $(UVMF_VIP_LIBRARY_HOME)/environment_packages/lc3_prediction_pkg/dpi

C_FILE_COMPILE_LIST_lc3_prediction_pkg ?= \

O_FILE_COMPILE_LIST_lc3_prediction_pkg ?= $(notdir $(C_FILE_COMPILE_LIST_lc3_prediction_pkg:.c=.o))

GCC_COMP_ARGS_lc3_prediction_pkg += -I$(lc3_prediction_ENV_DPI_SRC) \
	-fPIC

GCC_COMP_ARGS_lc3_prediction_pkg += $(lc3_prediction_ENV_GCC_COMP_ARGUMENTS)

GCC_LINK_ARGS_lc3_prediction_pkg += \
	 \
	-o .so

comp_lc3_prediction_pkg_c_files:
	@echo "--------------------------------"
	@echo "Compiling Environment C source"
	@echo "--------------------------------"
	gcc $(GCC_COMP_ARCH) $(GCC_COMP_ARGS_lc3_prediction_pkg) $(C_FILE_COMPILE_LIST_lc3_prediction_pkg)
	@echo "--------------------------------"
	@echo "Linking Environment C objects into a shared object"
	@echo "--------------------------------"
	gcc $(GCC_COMP_ARCH) $(GCC_LINK_ARGS_lc3_prediction_pkg) $(O_FILE_COMPILE_LIST_lc3_prediction_pkg)
	@echo "--------------------------------"
