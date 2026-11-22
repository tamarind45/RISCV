module idforward #(
	parameter REGADDR = 5
)(
  input  wire  [REGADDR-1:0]    rd_addr_write_i,
  input  wire  [REGADDR-1:0]    rs_addr_read_i,
  input  wire  							    rd_write_en_i,

	output logic                	forward_o
);

//====================================DECLARATION==============================================================//

	wire 	[REGADDR-1:0]	xor_rdrs;
	wire								same_addr;
	wire								notzero;

	assign	xor_rdrs 	= rd_addr_write_i ^ rs_addr_read_i;
	assign 	same_addr	= ~|xor_rdrs;
	assign	notzero		= |rd_addr_write_i;
	
	assign forward_o	= same_addr & notzero & rd_write_en_i; // forward if same addr, rd != x0, write_en = 1;

//============================================================================================================//

endmodule