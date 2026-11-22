module timer (
	input  logic        i_clk,
	input  logic        i_rstn,
	input  logic [11:0] i_addr,
	input  logic [31:0] i_wdata,
	input  logic [ 3:0] i_bmsk,
	input  logic        i_wren,
	output logic [31:0] o_rdata
);

//====================================DECLARATION==============================================================//
	wire        rst;
	wire [ 9:0] offset;
	wire        is_timer;
	wire        is_ctrl;
	wire        is_count_lo;
	wire        is_count_hi;
	wire        en_ctrl;
	wire        en_ctrl_en;
	wire        clr_now;
	wire        ctrl_en;
	wire [31:0] ctrl_rdata;
	wire [63:0] count;
//============================================================================================================//

//====================================COMBINATIONAL LOGIC=====================================================//
	assign rst = ~i_rstn;

	assign offset = i_addr[11:2];

	assign is_timer    = ~|offset[9:2];
	assign is_ctrl     = is_timer & ~offset[1] & ~offset[0];
	assign is_count_lo = is_timer & ~offset[1] &  offset[0];
	assign is_count_hi = is_timer &  offset[1] & ~offset[0];

	assign en_ctrl    = i_wren & is_ctrl;
	assign en_ctrl_en = en_ctrl & i_bmsk[0];
	assign clr_now    = en_ctrl_en & i_wdata[1];

	assign ctrl_rdata = {31'b0, ctrl_en};

	assign o_rdata = (ctrl_rdata & {32{is_ctrl}}) | (count[31:0] & {32{is_count_lo}}) | (count[63:32] & {32{is_count_hi}});
//============================================================================================================//

//==========================================MODULE============================================================//
	d_ffnbits #(.WIDTH(1)) ctrl_en_ff (.i_d(i_wdata[0]), .i_clk(i_clk), .i_rst(rst), .i_en(en_ctrl_en), .o_q(ctrl_en));

	counter64bits cnt (.i_clk(i_clk), .i_rst(rst), .i_clr(clr_now), .i_en(ctrl_en), .o_count(count));
//============================================================================================================//

endmodule