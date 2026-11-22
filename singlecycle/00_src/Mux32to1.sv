module Mux32to1 #(
	parameter WIDTH = 32
)(
	input  wire [WIDTH-1:0] d_i[31:0],
	input  wire [4:0]       s_i,
	output reg  [WIDTH-1:0] y_o
);

	// Declaration
	wire [WIDTH-1:0] d_i_temp_1[15:0];
	wire [WIDTH-1:0] d_i_temp_2[7:0];
	wire [WIDTH-1:0] d_i_temp_3[3:0];
	wire [WIDTH-1:0] d_i_temp_4[1:0];

	// Mux 32/2 = 16
	assign d_i_temp_1[0]  = (d_i[0]  & {WIDTH{~s_i[0]}}) | (d_i[1]  & {WIDTH{s_i[0]}});
	assign d_i_temp_1[1]  = (d_i[2]  & {WIDTH{~s_i[0]}}) | (d_i[3]  & {WIDTH{s_i[0]}});
	assign d_i_temp_1[2]  = (d_i[4]  & {WIDTH{~s_i[0]}}) | (d_i[5]  & {WIDTH{s_i[0]}});
	assign d_i_temp_1[3]  = (d_i[6]  & {WIDTH{~s_i[0]}}) | (d_i[7]  & {WIDTH{s_i[0]}});
	assign d_i_temp_1[4]  = (d_i[8]  & {WIDTH{~s_i[0]}}) | (d_i[9]  & {WIDTH{s_i[0]}});
	assign d_i_temp_1[5]  = (d_i[10] & {WIDTH{~s_i[0]}}) | (d_i[11] & {WIDTH{s_i[0]}});
	assign d_i_temp_1[6]  = (d_i[12] & {WIDTH{~s_i[0]}}) | (d_i[13] & {WIDTH{s_i[0]}});
	assign d_i_temp_1[7]  = (d_i[14] & {WIDTH{~s_i[0]}}) | (d_i[15] & {WIDTH{s_i[0]}});
	assign d_i_temp_1[8]  = (d_i[16] & {WIDTH{~s_i[0]}}) | (d_i[17] & {WIDTH{s_i[0]}});
	assign d_i_temp_1[9]  = (d_i[18] & {WIDTH{~s_i[0]}}) | (d_i[19] & {WIDTH{s_i[0]}});
	assign d_i_temp_1[10] = (d_i[20] & {WIDTH{~s_i[0]}}) | (d_i[21] & {WIDTH{s_i[0]}});
	assign d_i_temp_1[11] = (d_i[22] & {WIDTH{~s_i[0]}}) | (d_i[23] & {WIDTH{s_i[0]}});
	assign d_i_temp_1[12] = (d_i[24] & {WIDTH{~s_i[0]}}) | (d_i[25] & {WIDTH{s_i[0]}});
	assign d_i_temp_1[13] = (d_i[26] & {WIDTH{~s_i[0]}}) | (d_i[27] & {WIDTH{s_i[0]}});
	assign d_i_temp_1[14] = (d_i[28] & {WIDTH{~s_i[0]}}) | (d_i[29] & {WIDTH{s_i[0]}});
	assign d_i_temp_1[15] = (d_i[30] & {WIDTH{~s_i[0]}}) | (d_i[31] & {WIDTH{s_i[0]}});

	// Mux 16/2 = 8
	assign d_i_temp_2[0] = (d_i_temp_1[0]  & {WIDTH{~s_i[1]}}) | (d_i_temp_1[1]  & {WIDTH{s_i[1]}});
	assign d_i_temp_2[1] = (d_i_temp_1[2]  & {WIDTH{~s_i[1]}}) | (d_i_temp_1[3]  & {WIDTH{s_i[1]}});
	assign d_i_temp_2[2] = (d_i_temp_1[4]  & {WIDTH{~s_i[1]}}) | (d_i_temp_1[5]  & {WIDTH{s_i[1]}});
	assign d_i_temp_2[3] = (d_i_temp_1[6]  & {WIDTH{~s_i[1]}}) | (d_i_temp_1[7]  & {WIDTH{s_i[1]}});
	assign d_i_temp_2[4] = (d_i_temp_1[8]  & {WIDTH{~s_i[1]}}) | (d_i_temp_1[9]  & {WIDTH{s_i[1]}});
	assign d_i_temp_2[5] = (d_i_temp_1[10] & {WIDTH{~s_i[1]}}) | (d_i_temp_1[11] & {WIDTH{s_i[1]}});
	assign d_i_temp_2[6] = (d_i_temp_1[12] & {WIDTH{~s_i[1]}}) | (d_i_temp_1[13] & {WIDTH{s_i[1]}});
	assign d_i_temp_2[7] = (d_i_temp_1[14] & {WIDTH{~s_i[1]}}) | (d_i_temp_1[15] & {WIDTH{s_i[1]}});

	// Mux 8/2 = 4
	assign d_i_temp_3[0] = (d_i_temp_2[0] & {WIDTH{~s_i[2]}}) | (d_i_temp_2[1] & {WIDTH{s_i[2]}});
	assign d_i_temp_3[1] = (d_i_temp_2[2] & {WIDTH{~s_i[2]}}) | (d_i_temp_2[3] & {WIDTH{s_i[2]}});
	assign d_i_temp_3[2] = (d_i_temp_2[4] & {WIDTH{~s_i[2]}}) | (d_i_temp_2[5] & {WIDTH{s_i[2]}});
	assign d_i_temp_3[3] = (d_i_temp_2[6] & {WIDTH{~s_i[2]}}) | (d_i_temp_2[7] & {WIDTH{s_i[2]}});

	// Mux 4/2 = 2
	assign d_i_temp_4[0] = (d_i_temp_3[0] & {WIDTH{~s_i[3]}}) | (d_i_temp_3[1] & {WIDTH{s_i[3]}});
	assign d_i_temp_4[1] = (d_i_temp_3[2] & {WIDTH{~s_i[3]}}) | (d_i_temp_3[3] & {WIDTH{s_i[3]}});

	// Mux 2/2 = 1
	always_comb begin : outputsignal
		y_o = (d_i_temp_4[0] & {WIDTH{~s_i[4]}})
		    | (d_i_temp_4[1] & {WIDTH{s_i[4]}});
	end

endmodule