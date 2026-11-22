module left_shift_unsigned #(
  parameter WIDTH = 32,
	parameter SHIFT = 5
)(
	input		wire	[WIDTH-1:0] a_i,
	input		wire	[SHIFT-1:0] b_i,
	output	reg		[WIDTH-1:0] y_o
);

//*******************Declaration*******************//
	wire [WIDTH-1:0] 	data_temp [SHIFT-1:0];

	assign y_o = data_temp[4];

	assign data_temp[0] = b_i[0] ? {a_i					[WIDTH-2:0], 1'b0} 							: a_i;
	assign data_temp[1] = b_i[1] ? {data_temp[0][WIDTH-3:0], 2'b0}			 				: data_temp[0];
	assign data_temp[2] = b_i[2] ? {data_temp[1][WIDTH-5:0], 4'b0}							: data_temp[1];
	assign data_temp[3] = b_i[3] ? {data_temp[2][WIDTH-9:0], 8'b0}							: data_temp[2];
	assign data_temp[4] = b_i[4] ? {data_temp[3][WIDTH-17:0], 16'b0}						: data_temp[3];
//*************************************************//

endmodule