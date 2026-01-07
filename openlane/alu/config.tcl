# ----------------------------
# ALU OpenLane Configuration
# ----------------------------

set ::env(DESIGN_NAME) alu
set ::env(VERILOG_FILES) [glob $::env(DESIGN_DIR)/*.v]

# No clock (combinational design)
set ::env(CLOCK_PORT) ""
set ::env(CLOCK_PERIOD) 10

# Floorplan
set ::env(FP_CORE_UTIL) 30
set ::env(FP_ASPECT_RATIO) 1.0

# Placement
set ::env(PL_TARGET_DENSITY) 0.6

# Disable CTS
set ::env(RUN_CTS) 0
