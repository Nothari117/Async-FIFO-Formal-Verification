set_fml_appmode FXP

# Top design name
set design async_fifo

read_file -top $design \
          -format sverilog -sva -vcs \
          {-f ../RTL/filelist}


create_clock wr_clk -period 2
create_clock rd_clk -period 4

create_reset wr_rst_n -sense low
create_reset rd_rst_n -sense low


sim_run -stable
sim_save_reset

fxp_generate

