module forwardingunit #(
		parameter WIDTH = 32,
		parameter REG_LENGTH = 5
	)(
	input		wire	[REG_LENGTH-1:0] 	idex_rs1_i,
	input		wire	[REG_LENGTH-1:0] 	idex_rs2_i,
	input 	wire 	[REG_LENGTH-1:0]	exmem_rd_i,
	input 	wire 										exmem_wb_en_i,
	input 	wire	[REG_LENGTH-1:0]	memwb_rd_i,
	input 	wire 										memwb_wb_en_i,
	output 	logic	[1:0]							forwardsela_o,
  output  logic	[1:0]             forwardselb_o
);

//*******************Declaration*******************//

	// Assume that forward LSB bit will choose exmem_rd or memwb_rd, 0 and 1 relatively
	// Assume that forward MSB bit will choose nonforwarding or forwarding, 0 and 1 relatively
	// Remember that ex phase has higher priority

	// use XOR to compare, if there are same, '0 will be ans of XOR, use nand to set whenever same

	wire exhazard_a;
	wire exhazard_b;
	wire memhazard_a;
	wire memhazard_b;

	assign exhazard_a 	= (~|(idex_rs1_i ^ exmem_rd_i)) & exmem_wb_en_i & (|exmem_rd_i); // rd = rs1, ex_wb enable and not reg0
	assign exhazard_b 	= (~|(idex_rs2_i ^ exmem_rd_i)) & exmem_wb_en_i & (|exmem_rd_i);
	assign memhazard_a 	= (~|(idex_rs1_i ^ memwb_rd_i)) & memwb_wb_en_i & (|memwb_rd_i);
	assign memhazard_b 	= (~|(idex_rs2_i ^ memwb_rd_i)) & memwb_wb_en_i & (|memwb_rd_i);

	assign forwardsela_o[1] = exhazard_a | memhazard_a; // hazard and wr_en will enable forwarding
  assign forwardselb_o[1] = exhazard_b | memhazard_b;

	assign forwardsela_o[0] = ~exhazard_a & memhazard_a;	// cause only choose mem forwarding whenever memhazard happens without exhazard;
	assign forwardselb_o[0] = ~exhazard_b & memhazard_b;

//*************************************************//

endmodule