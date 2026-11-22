module hdu #(
		parameter WIDTH = 32,
		parameter REG_LENGTH = 5
	)(
	input		wire	[REG_LENGTH-1:0] 	ifid_rs1_i,
	input		wire	[REG_LENGTH-1:0] 	ifid_rs2_i,
	input 	wire 	[REG_LENGTH-1:0]	idex_rd_i,
	input 	wire 										ex_mem_read_en_i,
	output	logic										hazard_o
);

//*******************Declaration*******************//

	wire hazard0;
	wire hazard1;

	assign hazard0 	= ~|(ifid_rs1_i ^ idex_rd_i);
	assign hazard1 	= ~|(ifid_rs2_i ^ idex_rd_i);	// compare if rs == rd

	assign hazard_o = ex_mem_read_en_i & (hazard0 | hazard1) & (|idex_rd_i); // if memread and hazard and != x0, set hazard

//*************************************************//
endmodule