module left_shift_4bits #(
  parameter WIDTH = 4,
  parameter SHIFT = 2
)(
	input  wire [WIDTH-1:0] a_i,
	input  wire [SHIFT-1:0] b_i,
	output wire [WIDTH-1:0] y_o
);

//*******************Declaration*******************//
	wire [WIDTH-1:0] data_temp [SHIFT-1:0];

	assign y_o = data_temp[1];

	assign data_temp[0] = b_i[0] ? {a_i[WIDTH-2:0], 1'b0}       : a_i;
	assign data_temp[1] = b_i[1] ? {data_temp[0][WIDTH-3:0], 2'b0} : data_temp[0];
//*************************************************//

endmodule