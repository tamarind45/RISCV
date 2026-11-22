module sync_mem #(
	parameter WIDTH			 = 32,
	parameter START_ADDR = 32'h10000000,
  parameter ADDR_WIDTH = 12,
	parameter WORD_DEPTH = 1 << ADDR_WIDTH -2
)(
  input  wire        i_clk,
	input	 wire				 i_rstn,
  input  wire [31:0] i_addr,
  input  wire [31:0] i_wdata,
  input  wire [ 3:0] i_bmsk,
  input  wire        i_wren,
	input	 wire				 i_rden,
  output reg  [31:0] o_rdata
);

//====================================DECLARATION==============================================================//

	reg		[WIDTH-1:0]		memory [0:WORD_DEPTH-1];

	wire 								is_mem;
	wire								borrow;
	wire	[31:0]				offset_addr;
	wire	[31:0]				data_temp;

	assign is_mem = ~borrow & ~|offset_addr[31:ADDR_WIDTH];	// i_addr >= START_ADDR and addr in memory

//============================================================================================================//

//====================================COMBINATIONAL LOGIC=====================================================//

	always_comb begin : outputread
		if (is_mem) data_temp = memory[offset_addr];
		else				data_temp = '0;
	end

//============================================================================================================//

//=====================================SEQUENTIAL LOGIC=======================================================//

	always_ff @(posedge i_clk or negedge i_rstn) begin
		if (~i_rstn) begin
			for (i = 0; i < WORD_DEPTH; i = i + 1)
				memory[i] <= '0;
			o_rdata <= '0;
			end else begin
			if (is_mem && i_wren) begin      // dung vung mem thi moi ghi
				if (i_bmsk[0]) memory[offset_addr][ 7: 0] <= i_wdata[ 7: 0];
				if (i_bmsk[1]) memory[offset_addr][15: 8] <= i_wdata[15: 8];
				if (i_bmsk[2]) memory[offset_addr][23:16] <= i_wdata[23:16];
				if (i_bmsk[3]) memory[offset_addr][31:24] <= i_wdata[31:24];
			end
			if (i_rden) begin                 // doc: KHONG can is_mem nua, data_temp da tu lo
					o_rdata <= data_temp;
			end
		end
	end

//============================================================================================================//

//==========================================MODULE============================================================//

	adder sub	(.i_a(i_addr), .i_b(START_ADDR), .i_sub(1'b1), .i_unsigned(1'b1), .o_sum(offset_addr), .o_cout(borrow));

//============================================================================================================//
endmodule