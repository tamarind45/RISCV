module led (
	input  logic        i_clk,
	input  logic        i_rstn,
	input  logic [11:0] i_addr,
	input  logic [31:0] i_wdata,
	input  logic [ 3:0] i_bmsk,
	input  logic        i_wren,
	output logic [31:0] o_rdata,
	output logic [31:0] o_ledr,
	output logic [31:0] o_ledg,
	output logic [31:0] o_ledb
);

//====================================DECLARATION==============================================================//
	logic [17:0] ledr_reg;
	logic [ 7:0] ledg_reg;
	logic        ledb_reg;

	wire [9:0] offset;
	wire       is_ledr;
	wire       is_ledg;
	wire       is_ledb;
	wire       en_ledr;
	wire       en_ledg;
	wire       en_ledb;
//============================================================================================================//

//====================================COMBINATIONAL LOGIC=====================================================//
	assign offset = i_addr[11:2];

	assign is_ledr = ~|offset;                                      // 0x4000 000x, x : 0-> 3 deu la cua LEDR
	assign is_ledg = ~|offset[9:1] & offset[0];											// 0x4000 000x, x : 4-> 7 deu la cua LEDG
	assign is_ledb = ~|offset[9:2] & offset[1] & ~offset[0];        // 0x4000 000x, x : 8-> 11 deu la cua LEDB

	assign en_ledr = i_wren & is_ledr;
	assign en_ledg = i_wren & is_ledg;
	assign en_ledb = i_wren & is_ledb;

	assign o_ledr = {14'b0, ledr_reg};
	assign o_ledg = {24'b0, ledg_reg};
	assign o_ledb = {31'b0, ledb_reg};															// no effect on reserved area

	assign o_rdata = (o_ledr & {32{is_ledr}}) | (o_ledg & {32{is_ledg}}) | (o_ledb & {32{is_ledb}});
//============================================================================================================//

//=====================================SEQUENTIAL LOGIC=======================================================//
	always_ff @(posedge i_clk or negedge i_rstn) begin
		if (!i_rstn) begin
			ledr_reg <= 18'b0;
			ledg_reg <= 8'b0;
			ledb_reg <= 1'b0;
		end else begin
			if (en_ledr) begin
				if (i_bmsk[0]) ledr_reg[ 7: 0] <= i_wdata[ 7: 0];
				if (i_bmsk[1]) ledr_reg[15: 8] <= i_wdata[15: 8];
				if (i_bmsk[2]) ledr_reg[17:16] <= i_wdata[17:16];
			end
			if (en_ledg) begin
				if (i_bmsk[0]) ledg_reg <= i_wdata[7:0];
			end
			if (en_ledb) begin
				if (i_bmsk[0]) ledb_reg <= i_wdata[0];
			end
		end
	end
//============================================================================================================//

endmodule