# ============================================================
#   ASYNC FIFO  AEP (Automatic Extracted Properties) Script
# ============================================================

set_fml_appmode AEP
set design async_fifo
set_fml_var fml_aep_unique_name true

# ------------------------------------------------------------
# Enable FSM extraction & reporting
# ------------------------------------------------------------
set_app_var fml_enable_fsm_report_complexity true
set_app_var fml_trace_auto_fsm_state_extraction true

# ------------------------------------------------------------
# ------------------------------------------------------------
read_file -top $design \
          -format sverilog \
          -aep all+fsm_deadlock \
          -vcs "-f ../RTL/filelist"
# ------------------------------------------------------------
# Creating clocks
# ------------------------------------------------------------

# Write-side clock (500 MHz ? 2 ns)
create_clock wr_clk -period 2

# Read-side clock (250 MHz ? 4 ns)
create_clock rd_clk -period 4

# ------------------------------------------------------------
# Creating active-low resets
# ------------------------------------------------------------

create_reset wr_rst_n -sense low
create_reset rd_rst_n -sense low

# ------------------------------------------------------------
# Initialize + stabilize
# ------------------------------------------------------------
sim_run -stable
sim_save_reset

# ------------------------------------------------------------
# Run AEP extraction
# ------------------------------------------------------------
aep_generate -type fsm_fairness


