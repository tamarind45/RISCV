module muxsimplebus (
	input  logic [ 7:0] i_fieldsel,
	
	input  logic [31:0] i_rdata_dmem,
	input  logic [31:0] i_rdata_led,
	input  logic [31:0] i_rdata_hex,
	input  logic [31:0] i_rdata_sw,
	input  logic [31:0] i_rdata_key,
	input  logic [31:0] i_rdata_timer,
	input  logic [31:0] i_rdata_gpio,
	
	output logic [31:0] o_rdata
);

//====================================COMBINATIONAL LOGIC=====================================================//
	assign o_rdata = (i_rdata_dmem  & {32{i_fieldsel[0]}}) |
	                 (i_rdata_led   & {32{i_fieldsel[1]}}) |
	                 (i_rdata_hex   & {32{i_fieldsel[2]}}) |
	                 (i_rdata_sw    & {32{i_fieldsel[3]}}) |
	                 (i_rdata_key   & {32{i_fieldsel[4]}}) |
	                 (i_rdata_timer & {32{i_fieldsel[5]}}) |
	                 (i_rdata_gpio  & {32{i_fieldsel[6]}});
//============================================================================================================//

endmodule