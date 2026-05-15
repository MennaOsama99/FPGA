restart
add_force {/Read_Image_TRN/axi_clk} -radix hex {0 0ns} {1 5000ps} -repeat_every
10000ps
add_force {/Read_Image_TRN/axi_reset_n} -radix hex {0 0ns}
add_force {/Read_Image_TRN/s_axis_valid} -radix hex {0 0ns}

add_force {/Read_Image_TRN/s_axis_data} -radix hex {0 0ns}
add_force {/Read_Image_TRN/m_axis_ready} -radix hex {0 0ns}
run 10 ns
run 10 ns
add_force {/Read_Image_TRN/axi_reset_n} -radix hex {1 0ns}
add_force {/Read_Image_TRN/s_axis_valid} -radix hex {1 0ns}
run 10 ns
add_force {/Read_Image_TRN/m_axis_ready} -radix hex {1 0ns}
run 10 ns