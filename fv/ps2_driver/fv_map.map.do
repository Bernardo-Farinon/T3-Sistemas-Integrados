
//input ports
add mapped point clock_in clock_in -type PI PI
add mapped point reset_in reset_in -type PI PI
add mapped point clock_ps2 clock_ps2 -type PI PI
add mapped point data_ps2 data_ps2 -type PI PI

//output ports
add mapped point data_p[7] data_p[7] -type PO PO
add mapped point data_p[6] data_p[6] -type PO PO
add mapped point data_p[5] data_p[5] -type PO PO
add mapped point data_p[4] data_p[4] -type PO PO
add mapped point data_p[3] data_p[3] -type PO PO
add mapped point data_p[2] data_p[2] -type PO PO
add mapped point data_p[1] data_p[1] -type PO PO
add mapped point data_p[0] data_p[0] -type PO PO
add mapped point data_p_en data_p_en -type PO PO

//inout ports




//Sequential Pins
add mapped point data_p_reg[6]/q data_p_reg_reg[6]/Q  -type DFF DFF
add mapped point data_p_reg[5]/q data_p_reg_reg[5]/Q  -type DFF DFF
add mapped point data_p_reg[3]/q data_p_reg_reg[3]/Q  -type DFF DFF
add mapped point data_p_reg[4]/q data_p_reg_reg[4]/Q  -type DFF DFF
add mapped point data_p_reg[1]/q data_p_reg_reg[1]/Q  -type DFF DFF
add mapped point data_p_reg[2]/q data_p_reg_reg[2]/Q  -type DFF DFF
add mapped point data_p_reg[0]/q data_p_reg_reg[0]/Q  -type DFF DFF
add mapped point data_p_en_reg/q data_p_en_reg_reg/Q  -type DFF DFF
add mapped point state/q state_reg/Q  -type DFF DFF
add mapped point parity_bit/q parity_bit_reg/Q  -type DFF DFF
add mapped point bit_count[3]/q bit_count_reg[3]/Q  -type DFF DFF
add mapped point shift_reg[6]/q shift_reg_reg[6]/Q  -type DFF DFF
add mapped point shift_reg[2]/q shift_reg_reg[2]/Q  -type DFF DFF
add mapped point bit_count[0]/q bit_count_reg[0]/Q  -type DFF DFF
add mapped point bit_count[2]/q bit_count_reg[2]/Q  -type DFF DFF
add mapped point shift_reg[4]/q shift_reg_reg[4]/Q  -type DFF DFF
add mapped point shift_reg[7]/q shift_reg_reg[7]/Q  -type DFF DFF
add mapped point shift_reg[3]/q shift_reg_reg[3]/Q  -type DFF DFF
add mapped point shift_reg[5]/q shift_reg_reg[5]/Q  -type DFF DFF
add mapped point shift_reg[1]/q shift_reg_reg[1]/Q  -type DFF DFF
add mapped point bit_count[1]/q bit_count_reg[1]/Q  -type DFF DFF
add mapped point shift_reg[0]/q shift_reg_reg[0]/QN  -type DFF DFF
add mapped point clk_ps2_prev/q clk_ps2_prev_reg/Q  -type DFF DFF
add mapped point clk_ps2_sync/q clk_ps2_sync_reg/Q  -type DFF DFF



//Black Boxes



//Empty Modules as Blackboxes
