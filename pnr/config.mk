export DESIGN_NAME = gcd
export PLATFORM    = sky130hd

# Paths are relative to this file, so the project can live anywhere
export PROJ_DIR      := $(abspath $(dir $(DESIGN_CONFIG))/..)
export VERILOG_FILES  = $(PROJ_DIR)/rtl/gcd.v
export SDC_FILE       = $(PROJ_DIR)/pnr/constraint.sdc

# Adders degrade GCD
export ADDER_MAP_FILE :=

export CORE_UTILIZATION = 38
export TNS_END_PERCENT = 100
export SETUP_REPAIR_PHASES = PARALLEL_EVAL
export SWAP_ARITH_OPERATORS = 1
export OPENROAD_HIERARCHICAL = 1
