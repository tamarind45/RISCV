module dmem #(
	parameter logic [31:0] START_ADDR = 32'h8400_0000,
	parameter int unsigned ADDR_WIDTH = 14
)(
	input  logic        i_clk,
	input  logic [31:0] i_addr,
	input  logic [31:0] i_wdata,
	input  logic [ 3:0] i_bmsk,
	input  logic        i_wren,
	output logic [31:0] o_rdata
);

//====================================DECLARATION==============================================================//
	localparam int unsigned WORD_DEPTH = (1 << (ADDR_WIDTH - 2));

	logic [31:0]            memory [0:WORD_DEPTH-1];

	wire                    borrow;        // 1 khi i_addr < START_ADDR
	wire  [31:0]            offset_addr;   
	wire                    is_mem;
	wire  [ADDR_WIDTH-3:0]  word_idx;

	assign is_mem   = ~borrow & ~|offset_addr[31:ADDR_WIDTH];
	assign word_idx = offset_addr[ADDR_WIDTH-1:2];     
//============================================================================================================//

//	initial begin
//			for (int i = 0; i < WORD_DEPTH; i++) memory[i] = '0;   // tránh đọc ra X ở ô chưa ghi
//	end

//====================================COMBINATIONAL LOGIC=====================================================//
	always_comb begin : outputread
		if (is_mem) o_rdata = memory[word_idx];
		else        o_rdata = '0;
	end
//============================================================================================================//

//=====================================SEQUENTIAL LOGIC=======================================================//
	always_ff @(posedge i_clk) begin
		if (i_wren & is_mem) begin
			if (i_bmsk[0]) memory[word_idx][ 7: 0] <= i_wdata[ 7: 0];
			if (i_bmsk[1]) memory[word_idx][15: 8] <= i_wdata[15: 8];
			if (i_bmsk[2]) memory[word_idx][23:16] <= i_wdata[23:16];
			if (i_bmsk[3]) memory[word_idx][31:24] <= i_wdata[31:24];
		end
	end
//============================================================================================================//

//==========================================MODULE============================================================//
	add_subtract_32bits sub (.x_i(i_addr), .y_i(START_ADDR), .cin_i(1'b1), .s_o(offset_addr), .cout_o(borrow), .final_cin_o());
//============================================================================================================//

endmodule
