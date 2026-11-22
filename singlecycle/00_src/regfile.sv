module regfile #(
  parameter WIDTH 		= 32,
	parameter REG_NUM_D = 32,
	parameter REG_NUM_B = 5
)(
	input 	wire 	[REG_NUM_B-1:0] rs1_addr_read_i,
	input		wire	[REG_NUM_B-1:0]	rs2_addr_read_i,
	input		wire	[REG_NUM_B-1:0] rd_addr_write_i,
	input 	wire	[WIDTH-1:0]			rd_data_write_i,
	input 	wire									rd_write_en_i,
	input 	wire									clk_i,
	input		wire									rst_ni,
	output	reg		[WIDTH-1:0] 		rs1_data_read_o,
	output 	reg		[WIDTH-1:0]			rs2_data_read_o
);

//*******************Declaration*******************//
	reg [WIDTH-1:0] 		register [REG_NUM_D-1:0];
	wire[REG_NUM_D-1:0] en_temp_o ;
//*************************************************//

//*******************Combinational Logic*******************//

//********************************************************//

//*******************Sequential Logic*******************//
	always_ff @(posedge clk_i or negedge rst_ni) begin
		if (~rst_ni) begin
			for (int i = 0; i < REG_NUM_D; i++) begin
					register[i] <= '0;
			end
		end else begin
			for (int i = 1; i < REG_NUM_D; i++) begin
				if (en_temp_o[i] && rd_write_en_i) begin
					register[i] <= rd_data_write_i;
				end
			end
		end
	end
//******************************************************//

//***********************Module*************************//
Decoder5to32 	Dec 	(.d_i(rd_addr_write_i), .y_o(en_temp_o));
Mux32to1 			Mux1	(.d_i(register)				, .s_i(rs1_addr_read_i), .y_o(rs1_data_read_o));
Mux32to1 			Mux2	(.d_i(register)				, .s_i(rs2_addr_read_i), .y_o(rs2_data_read_o));
//******************************************************//
endmodule
