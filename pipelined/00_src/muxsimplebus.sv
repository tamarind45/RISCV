module muxsimplebus (
	input  logic [ 7:0] i_fieldsel,
	
	input  logic [31:0] i_rdata_dmem,
	input  logic [31:0] i_rdata_led,
	input  logic [31:0] i_rdata_hex,
	input  logic [31:0] i_rdata_sw,
	input  logic [31:0] i_rdata_key,
	input  logic [31:0] i_rdata_timer,
	input  logic [31:0] i_rdata_gpio,
	input	 logic        i_clk,
	input  logic        i_rstn,
	input  logic				i_rden,
	
	output logic [31:0] o_rdata
);

//====================================DECLARATION==============================================================//
	wire [31:0] rdata_periph;
	wire [31:0] rdata_periph_q;  
	wire dmem_sel_q;
//=========================================================================================

//====================================COMBINATIONAL LOGIC=====================================================//
	assign rdata_periph = (i_rdata_led   & {32{i_fieldsel[1]}}) |
	                      (i_rdata_hex   & {32{i_fieldsel[2]}}) |
	                      (i_rdata_sw    & {32{i_fieldsel[3]}}) |
	                      (i_rdata_key   & {32{i_fieldsel[4]}}) |
	                      (i_rdata_timer & {32{i_fieldsel[5]}}) |
	                      (i_rdata_gpio  & {32{i_fieldsel[6]}});

	assign o_rdata = (i_rdata_dmem & {32{dmem_sel_q}}) | rdata_periph_q;
//============================================================================================================//

//==========================================MODULE============================================================//
	d_ffnbits #(.WIDTH(32)) periph_ff (.i_d(rdata_periph), .i_clk(i_clk), .i_rst(~i_rstn), .i_en(i_rden), .o_q(rdata_periph_q));
	d_ffnbits #(.WIDTH(1)) dmem_sel_ff (.i_d(i_fieldsel[0]), .i_clk(i_clk), .i_rst(~i_rstn), .i_en(i_rden), .o_q(dmem_sel_q));
//============================================================================================================//
endmodule