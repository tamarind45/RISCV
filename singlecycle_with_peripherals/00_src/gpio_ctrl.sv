module gpio_ctrl (
	input  logic        i_clk,
	input  logic        i_rstn,
	input  logic [11:0] i_addr,
	input  logic [31:0] i_wdata,
	input  logic [ 3:0] i_bmsk,
	input  logic        i_wren,
	input  logic [31:0] i_gpio_in,
	output logic [31:0] o_rdata,
	output logic [31:0] o_gpio_out,
	output logic [31:0] o_gpio_dir
);

//====================================DECLARATION==============================================================//
	reg		[31:0] gpio_out_reg;
	reg		[31:0] gpio_dir_reg;

	wire         rst;
	wire [ 9:0]  offset;
	wire         is_out;
	wire         is_dir;
	wire         is_in;
	wire         en_out;
	wire         en_dir;
	wire [31:0]  in_meta;
	wire [31:0]  in_sync;
	wire [31:0]  gpio_level;
//============================================================================================================//

//====================================COMBINATIONAL LOGIC=====================================================//
	assign rst    = ~i_rstn;
	assign offset = i_addr[11:2];

	assign is_out = ~|offset;
	assign is_dir = ~|offset[9:1] & offset[0];
	assign is_in  = ~|offset[9:2] & offset[1] & ~offset[0];

	assign en_out = i_wren & is_out;
	assign en_dir = i_wren & is_dir;

	assign gpio_level = (gpio_out_reg & gpio_dir_reg) | (~gpio_dir_reg & in_sync);

	assign o_gpio_out = gpio_out_reg;
	assign o_gpio_dir = gpio_dir_reg;

	assign o_rdata = (gpio_out_reg & {32{is_out}}) | (gpio_dir_reg & {32{is_dir}}) | (gpio_level & {32{is_in}});
//============================================================================================================//

//==========================================MODULE============================================================//
	d_ffnbits #(.WIDTH(32)) in_ff1 (.i_d(i_gpio_in), .i_clk(i_clk), .i_rst(rst), .i_en(1'b1), .o_q(in_meta));
	d_ffnbits #(.WIDTH(32)) in_ff2 (.i_d(in_meta),   .i_clk(i_clk), .i_rst(rst), .i_en(1'b1), .o_q(in_sync));
//============================================================================================================//

//=====================================SEQUENTIAL LOGIC=======================================================//
	always_ff @(posedge i_clk or negedge i_rstn) begin
		if (!i_rstn) begin
			gpio_out_reg <= 32'b0;
			gpio_dir_reg <= 32'b0;
		end else begin
			if (en_out) begin
				if (i_bmsk[0]) gpio_out_reg[ 7: 0] <= i_wdata[ 7: 0];
				if (i_bmsk[1]) gpio_out_reg[15: 8] <= i_wdata[15: 8];
				if (i_bmsk[2]) gpio_out_reg[23:16] <= i_wdata[23:16];
				if (i_bmsk[3]) gpio_out_reg[31:24] <= i_wdata[31:24];
			end
			if (en_dir) begin
				if (i_bmsk[0]) gpio_dir_reg[ 7: 0] <= i_wdata[ 7: 0];
				if (i_bmsk[1]) gpio_dir_reg[15: 8] <= i_wdata[15: 8];
				if (i_bmsk[2]) gpio_dir_reg[23:16] <= i_wdata[23:16];
				if (i_bmsk[3]) gpio_dir_reg[31:24] <= i_wdata[31:24];
			end
		end
	end
//============================================================================================================//

endmodule