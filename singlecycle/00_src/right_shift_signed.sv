module right_shift_signed #(
  parameter WIDTH = 32,
	parameter SHIFT = 5
)(
	input		wire	[WIDTH-1:0] a_i,
	input		wire	[SHIFT-1:0] b_i,
	output	reg		[WIDTH-1:0] y_o
);

//*******************Declaration*******************//
	wire [WIDTH-1:0] 	data_temp [SHIFT-1:0];
	wire 							sign_bit;

	assign y_o = data_temp[SHIFT-1];
	assign sign_bit = a_i[WIDTH-1];

assign data_temp[0] = b_i[0] ? {{ 1{sign_bit}}, a_i[WIDTH-1:1]}      		 : a_i;
assign data_temp[1] = b_i[1] ? {{ 2{sign_bit}}, data_temp[0][WIDTH-1:2]} : data_temp[0];
assign data_temp[2] = b_i[2] ? {{ 4{sign_bit}}, data_temp[1][WIDTH-1:4]} : data_temp[1];
assign data_temp[3] = b_i[3] ? {{ 8{sign_bit}}, data_temp[2][WIDTH-1:8]} : data_temp[2];
assign data_temp[4] = b_i[4] ? {{16{sign_bit}}, data_temp[3][WIDTH-1:16]}: data_temp[3];
//*************************************************//

endmodule