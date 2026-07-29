set_units -time ns

create_clock -name clk -period 10 [get_ports clk]

create_generated_clock \
-name clk_enc \
-source [get_ports clk] \
-divide_by 1 \
[get_pins enc_block/clk]

create_generated_clock \
-name clk_dec \
-source [get_ports clk] \
-divide_by 1 \
[get_pins dec_block/clk]

create_generated_clock \
-name clk_keymem \
-source [get_ports clk] \
-divide_by 1 \
[get_pins keymem/clk]

set_clock_uncertainty 0.2 [get_clocks clk]

set_input_delay 2 -clock clk [all_inputs]
set_output_delay 2 -clock clk [all_outputs]

set_operating_conditions ss0p95v125c -library saed32rvt_ss0p95v125c
