module sw_btn (
	input  logic        i_clk,
	input  logic        i_rstn,
	input  logic [11:0] i_addr,
	input  logic [17:0] i_sw,
	input  logic [ 3:0] i_key,
	output logic [31:0] o_rdata_sw,
	output logic [31:0] o_rdata_key
);

//====================================DECLARATION==============================================================//
	wire [ 9:0] offset;
	wire        is_reg;
	wire        rst;
	wire [ 3:0] key_pressed;
	wire [17:0] sw_meta;
	wire [17:0] sw_sync;
	wire [ 3:0] key_meta;
	wire [ 3:0] key_sync;
//============================================================================================================//

//====================================COMBINATIONAL LOGIC=====================================================//
	assign rst         = ~i_rstn;
	assign key_pressed = ~i_key;

	assign offset = i_addr[11:2];
	assign is_reg = ~|offset;

	assign o_rdata_sw  = {14'b0, sw_sync}  & {32{is_reg}};
	assign o_rdata_key = {28'b0, key_sync} & {32{is_reg}};
//============================================================================================================//

//==========================================MODULE============================================================//
	d_ffnbits #(.WIDTH(18)) sw_ff1  (.i_d(i_sw),        .i_clk(i_clk), .i_rst(rst), .i_en(1'b1), .o_q(sw_meta));
	d_ffnbits #(.WIDTH(18)) sw_ff2  (.i_d(sw_meta),     .i_clk(i_clk), .i_rst(rst), .i_en(1'b1), .o_q(sw_sync));
	d_ffnbits #(.WIDTH(4))  key_ff1 (.i_d(key_pressed), .i_clk(i_clk), .i_rst(rst), .i_en(1'b1), .o_q(key_meta));
	d_ffnbits #(.WIDTH(4))  key_ff2 (.i_d(key_meta),    .i_clk(i_clk), .i_rst(rst), .i_en(1'b1), .o_q(key_sync));
//============================================================================================================//

endmodule