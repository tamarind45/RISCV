//*******************************************//
module add_subtract_32bits #(
		parameter WIDTH = 32
	)(
	input		wire	[WIDTH-1:0] 	x_i,
	input		wire	[WIDTH-1:0] 	y_i,
	input 	wire 								cin_i,
	output 	reg 	[WIDTH-1:0]		s_o,
	output 	reg									cout_o,

  output  reg                 final_cin_o
);
//*******************Declaration*******************//
	wire  [WIDTH-1:0] y_i_temp;
	wire  [WIDTH-2:0] carry_temp;
  wire              cout_temp;

	assign y_i_temp     = y_i ^ {WIDTH{cin_i}};
  assign final_cin_o  = carry_temp[WIDTH-2] ^ cin_i; // tat ca c deu khac so voi thuc te
  assign cout_o       = cout_temp ^ cin_i;
//*************************************************//

  full_adder f0  (.a_i(x_i[0]),  .b_i(y_i_temp[0]),  .cin_i(cin_i),          .s_o(s_o[0]),  .cout_o(carry_temp[0]));
  full_adder f1  (.a_i(x_i[1]),  .b_i(y_i_temp[1]),  .cin_i(carry_temp[0]),  .s_o(s_o[1]),  .cout_o(carry_temp[1]));
  full_adder f2  (.a_i(x_i[2]),  .b_i(y_i_temp[2]),  .cin_i(carry_temp[1]),  .s_o(s_o[2]),  .cout_o(carry_temp[2]));
  full_adder f3  (.a_i(x_i[3]),  .b_i(y_i_temp[3]),  .cin_i(carry_temp[2]),  .s_o(s_o[3]),  .cout_o(carry_temp[3]));
  full_adder f4  (.a_i(x_i[4]),  .b_i(y_i_temp[4]),  .cin_i(carry_temp[3]),  .s_o(s_o[4]),  .cout_o(carry_temp[4]));
  full_adder f5  (.a_i(x_i[5]),  .b_i(y_i_temp[5]),  .cin_i(carry_temp[4]),  .s_o(s_o[5]),  .cout_o(carry_temp[5]));
  full_adder f6  (.a_i(x_i[6]),  .b_i(y_i_temp[6]),  .cin_i(carry_temp[5]),  .s_o(s_o[6]),  .cout_o(carry_temp[6]));
  full_adder f7  (.a_i(x_i[7]),  .b_i(y_i_temp[7]),  .cin_i(carry_temp[6]),  .s_o(s_o[7]),  .cout_o(carry_temp[7]));
  full_adder f8  (.a_i(x_i[8]),  .b_i(y_i_temp[8]),  .cin_i(carry_temp[7]),  .s_o(s_o[8]),  .cout_o(carry_temp[8]));
  full_adder f9  (.a_i(x_i[9]),  .b_i(y_i_temp[9]),  .cin_i(carry_temp[8]),  .s_o(s_o[9]),  .cout_o(carry_temp[9]));
  full_adder f10 (.a_i(x_i[10]), .b_i(y_i_temp[10]), .cin_i(carry_temp[9]),  .s_o(s_o[10]), .cout_o(carry_temp[10]));
  full_adder f11 (.a_i(x_i[11]), .b_i(y_i_temp[11]), .cin_i(carry_temp[10]), .s_o(s_o[11]), .cout_o(carry_temp[11]));
  full_adder f12 (.a_i(x_i[12]), .b_i(y_i_temp[12]), .cin_i(carry_temp[11]), .s_o(s_o[12]), .cout_o(carry_temp[12]));
  full_adder f13 (.a_i(x_i[13]), .b_i(y_i_temp[13]), .cin_i(carry_temp[12]), .s_o(s_o[13]), .cout_o(carry_temp[13]));
  full_adder f14 (.a_i(x_i[14]), .b_i(y_i_temp[14]), .cin_i(carry_temp[13]), .s_o(s_o[14]), .cout_o(carry_temp[14]));
  full_adder f15 (.a_i(x_i[15]), .b_i(y_i_temp[15]), .cin_i(carry_temp[14]), .s_o(s_o[15]), .cout_o(carry_temp[15]));
  full_adder f16 (.a_i(x_i[16]), .b_i(y_i_temp[16]), .cin_i(carry_temp[15]), .s_o(s_o[16]), .cout_o(carry_temp[16]));
  full_adder f17 (.a_i(x_i[17]), .b_i(y_i_temp[17]), .cin_i(carry_temp[16]), .s_o(s_o[17]), .cout_o(carry_temp[17]));
  full_adder f18 (.a_i(x_i[18]), .b_i(y_i_temp[18]), .cin_i(carry_temp[17]), .s_o(s_o[18]), .cout_o(carry_temp[18]));
  full_adder f19 (.a_i(x_i[19]), .b_i(y_i_temp[19]), .cin_i(carry_temp[18]), .s_o(s_o[19]), .cout_o(carry_temp[19]));
  full_adder f20 (.a_i(x_i[20]), .b_i(y_i_temp[20]), .cin_i(carry_temp[19]), .s_o(s_o[20]), .cout_o(carry_temp[20]));
  full_adder f21 (.a_i(x_i[21]), .b_i(y_i_temp[21]), .cin_i(carry_temp[20]), .s_o(s_o[21]), .cout_o(carry_temp[21]));
  full_adder f22 (.a_i(x_i[22]), .b_i(y_i_temp[22]), .cin_i(carry_temp[21]), .s_o(s_o[22]), .cout_o(carry_temp[22]));
  full_adder f23 (.a_i(x_i[23]), .b_i(y_i_temp[23]), .cin_i(carry_temp[22]), .s_o(s_o[23]), .cout_o(carry_temp[23]));
  full_adder f24 (.a_i(x_i[24]), .b_i(y_i_temp[24]), .cin_i(carry_temp[23]), .s_o(s_o[24]), .cout_o(carry_temp[24]));
  full_adder f25 (.a_i(x_i[25]), .b_i(y_i_temp[25]), .cin_i(carry_temp[24]), .s_o(s_o[25]), .cout_o(carry_temp[25]));
  full_adder f26 (.a_i(x_i[26]), .b_i(y_i_temp[26]), .cin_i(carry_temp[25]), .s_o(s_o[26]), .cout_o(carry_temp[26]));
  full_adder f27 (.a_i(x_i[27]), .b_i(y_i_temp[27]), .cin_i(carry_temp[26]), .s_o(s_o[27]), .cout_o(carry_temp[27]));
  full_adder f28 (.a_i(x_i[28]), .b_i(y_i_temp[28]), .cin_i(carry_temp[27]), .s_o(s_o[28]), .cout_o(carry_temp[28]));
  full_adder f29 (.a_i(x_i[29]), .b_i(y_i_temp[29]), .cin_i(carry_temp[28]), .s_o(s_o[29]), .cout_o(carry_temp[29]));
  full_adder f30 (.a_i(x_i[30]), .b_i(y_i_temp[30]), .cin_i(carry_temp[29]), .s_o(s_o[30]), .cout_o(carry_temp[30]));
  full_adder f31 (.a_i(x_i[31]), .b_i(y_i_temp[31]), .cin_i(carry_temp[30]), .s_o(s_o[31]), .cout_o(cout_temp));

endmodule