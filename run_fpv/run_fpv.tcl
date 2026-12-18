set_fml_appmode FPV 
set design async_fifo

read_file -top async_fifo -format sverilog -sva -vcs {-f ../RTL/filelist}
# -------------------------------------------------------------
# Clock and Reset Setup
# (your FIFO has TWO clocks and TWO resets)
# -------------------------------------------------------------

# Write-side clock
create_clock wr_clk -period 10

# Read-side clock
create_clock rd_clk -period 14

# Write-side reset (active low)
create_reset wr_rst_n -sense low 

# Read-side reset (active low)
create_reset rd_rst_n -sense low 

# -------------------------------------------------------------
# Simulation-friendly reset settling
# -------------------------------------------------------------
sim_run -stable
sim_save_reset
