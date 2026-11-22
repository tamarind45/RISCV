//*******************************************//
module adder #(
  parameter WIDTH = 32
)(
  input  wire [WIDTH-1:0]  i_a,
  input  wire [WIDTH-1:0]  i_b,
  input  wire              i_sub,
  input  wire              i_unsigned,
  output reg  [WIDTH-1:0]  o_sum,
  output reg               o_cout
);
//*******************Declaration*******************//
  wire [WIDTH-1:0] i_b_temp;
  wire [WIDTH-2:0] carry_temp;
  wire             cout_temp;
  wire             less_unsigned;
  wire             less_signed;

  assign i_b_temp 					= i_b ^ {WIDTH{i_sub}};
	assign less_unsigned 			=	cout_temp ^ i_sub;   // 1 if a < b unsigned, 0 if a >=b unsigned
	assign less_signed				= cout_temp ^ carry_temp[30] ^ o_sum[31];
  assign o_cout   					= i_unsigned ? less_unsigned : less_signed;
//*************************************************//

  full_adder f0  (.a_i(i_a[0]),  .b_i(i_b_temp[0]),  .cin_i(i_sub),          .s_o(o_sum[0]),  .cout_o(carry_temp[0]));
  full_adder f1  (.a_i(i_a[1]),  .b_i(i_b_temp[1]),  .cin_i(carry_temp[0]),  .s_o(o_sum[1]),  .cout_o(carry_temp[1]));
  full_adder f2  (.a_i(i_a[2]),  .b_i(i_b_temp[2]),  .cin_i(carry_temp[1]),  .s_o(o_sum[2]),  .cout_o(carry_temp[2]));
  full_adder f3  (.a_i(i_a[3]),  .b_i(i_b_temp[3]),  .cin_i(carry_temp[2]),  .s_o(o_sum[3]),  .cout_o(carry_temp[3]));
  full_adder f4  (.a_i(i_a[4]),  .b_i(i_b_temp[4]),  .cin_i(carry_temp[3]),  .s_o(o_sum[4]),  .cout_o(carry_temp[4]));
  full_adder f5  (.a_i(i_a[5]),  .b_i(i_b_temp[5]),  .cin_i(carry_temp[4]),  .s_o(o_sum[5]),  .cout_o(carry_temp[5]));
  full_adder f6  (.a_i(i_a[6]),  .b_i(i_b_temp[6]),  .cin_i(carry_temp[5]),  .s_o(o_sum[6]),  .cout_o(carry_temp[6]));
  full_adder f7  (.a_i(i_a[7]),  .b_i(i_b_temp[7]),  .cin_i(carry_temp[6]),  .s_o(o_sum[7]),  .cout_o(carry_temp[7]));
  full_adder f8  (.a_i(i_a[8]),  .b_i(i_b_temp[8]),  .cin_i(carry_temp[7]),  .s_o(o_sum[8]),  .cout_o(carry_temp[8]));
  full_adder f9  (.a_i(i_a[9]),  .b_i(i_b_temp[9]),  .cin_i(carry_temp[8]),  .s_o(o_sum[9]),  .cout_o(carry_temp[9]));
  full_adder f10 (.a_i(i_a[10]), .b_i(i_b_temp[10]), .cin_i(carry_temp[9]),  .s_o(o_sum[10]), .cout_o(carry_temp[10]));
  full_adder f11 (.a_i(i_a[11]), .b_i(i_b_temp[11]), .cin_i(carry_temp[10]), .s_o(o_sum[11]), .cout_o(carry_temp[11]));
  full_adder f12 (.a_i(i_a[12]), .b_i(i_b_temp[12]), .cin_i(carry_temp[11]), .s_o(o_sum[12]), .cout_o(carry_temp[12]));
  full_adder f13 (.a_i(i_a[13]), .b_i(i_b_temp[13]), .cin_i(carry_temp[12]), .s_o(o_sum[13]), .cout_o(carry_temp[13]));
  full_adder f14 (.a_i(i_a[14]), .b_i(i_b_temp[14]), .cin_i(carry_temp[13]), .s_o(o_sum[14]), .cout_o(carry_temp[14]));
  full_adder f15 (.a_i(i_a[15]), .b_i(i_b_temp[15]), .cin_i(carry_temp[14]), .s_o(o_sum[15]), .cout_o(carry_temp[15]));
  full_adder f16 (.a_i(i_a[16]), .b_i(i_b_temp[16]), .cin_i(carry_temp[15]), .s_o(o_sum[16]), .cout_o(carry_temp[16]));
  full_adder f17 (.a_i(i_a[17]), .b_i(i_b_temp[17]), .cin_i(carry_temp[16]), .s_o(o_sum[17]), .cout_o(carry_temp[17]));
  full_adder f18 (.a_i(i_a[18]), .b_i(i_b_temp[18]), .cin_i(carry_temp[17]), .s_o(o_sum[18]), .cout_o(carry_temp[18]));
  full_adder f19 (.a_i(i_a[19]), .b_i(i_b_temp[19]), .cin_i(carry_temp[18]), .s_o(o_sum[19]), .cout_o(carry_temp[19]));
  full_adder f20 (.a_i(i_a[20]), .b_i(i_b_temp[20]), .cin_i(carry_temp[19]), .s_o(o_sum[20]), .cout_o(carry_temp[20]));
  full_adder f21 (.a_i(i_a[21]), .b_i(i_b_temp[21]), .cin_i(carry_temp[20]), .s_o(o_sum[21]), .cout_o(carry_temp[21]));
  full_adder f22 (.a_i(i_a[22]), .b_i(i_b_temp[22]), .cin_i(carry_temp[21]), .s_o(o_sum[22]), .cout_o(carry_temp[22]));
  full_adder f23 (.a_i(i_a[23]), .b_i(i_b_temp[23]), .cin_i(carry_temp[22]), .s_o(o_sum[23]), .cout_o(carry_temp[23]));
  full_adder f24 (.a_i(i_a[24]), .b_i(i_b_temp[24]), .cin_i(carry_temp[23]), .s_o(o_sum[24]), .cout_o(carry_temp[24]));
  full_adder f25 (.a_i(i_a[25]), .b_i(i_b_temp[25]), .cin_i(carry_temp[24]), .s_o(o_sum[25]), .cout_o(carry_temp[25]));
  full_adder f26 (.a_i(i_a[26]), .b_i(i_b_temp[26]), .cin_i(carry_temp[25]), .s_o(o_sum[26]), .cout_o(carry_temp[26]));
  full_adder f27 (.a_i(i_a[27]), .b_i(i_b_temp[27]), .cin_i(carry_temp[26]), .s_o(o_sum[27]), .cout_o(carry_temp[27]));
  full_adder f28 (.a_i(i_a[28]), .b_i(i_b_temp[28]), .cin_i(carry_temp[27]), .s_o(o_sum[28]), .cout_o(carry_temp[28]));
  full_adder f29 (.a_i(i_a[29]), .b_i(i_b_temp[29]), .cin_i(carry_temp[28]), .s_o(o_sum[29]), .cout_o(carry_temp[29]));
  full_adder f30 (.a_i(i_a[30]), .b_i(i_b_temp[30]), .cin_i(carry_temp[29]), .s_o(o_sum[30]), .cout_o(carry_temp[30]));
  full_adder f31 (.a_i(i_a[31]), .b_i(i_b_temp[31]), .cin_i(carry_temp[30]), .s_o(o_sum[31]), .cout_o(cout_temp));

endmodule