module demuxsimplebus (
	input  logic [31:0] i_wdata,
	input  logic [ 3:0] i_bmsk,
	input  logic        i_wren,
	input  logic [ 7:0] i_fieldsel,

	output logic [31:0] o_wdata,
	output logic [ 3:0] o_bmsk,
	
	output logic        o_wren_dmem,
	output logic        o_wren_led,
	output logic        o_wren_hex,
	output logic        o_wren_sw,
	output logic        o_wren_key,
	output logic        o_wren_timer,
	output logic        o_wren_gpio,
	output logic        o_wren_tb
);

//====================================COMBINATIONAL LOGIC=====================================================//
	assign o_wdata      = i_wdata;
	assign o_bmsk       = i_bmsk;

	assign o_wren_dmem  = i_wren & i_fieldsel[0];
	assign o_wren_led   = i_wren & i_fieldsel[1];
	assign o_wren_hex   = i_wren & i_fieldsel[2];
	assign o_wren_sw    = i_wren & i_fieldsel[3];
	assign o_wren_key   = i_wren & i_fieldsel[4];
	assign o_wren_timer = i_wren & i_fieldsel[5];
	assign o_wren_gpio  = i_wren & i_fieldsel[6];
	assign o_wren_tb    = i_wren & i_fieldsel[7]; // correct field has its own write enable signal
//============================================================================================================//

endmodule