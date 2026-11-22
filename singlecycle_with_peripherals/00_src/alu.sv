module alu #(
  parameter WIDTH 		= 32
)(
	input 	wire 	[WIDTH-1:0] operand_a_i,
	input		wire	[WIDTH-1:0]	operand_b_i,
	input		wire	[3:0]				alu_op_i,
	output	reg		[WIDTH-1:0] result_o
);

/*alu_op_i	
4'b0000	ADD	A + B
4'b0001	SUB A - B
4'b0010	AND A and B
4'b0011	OR  A | B
4'b0100	XOR A ^ B
4'b0101	SLL A << B[4:0]
4'b0110	SRL A >> B[4:0]
4'b0111	SRA A >>> B[4:0]
4'b1000	SLT (signed(A) < signed(B)) ? 1 : 0
4'b1001	SLTU (A < B) ? 1 : 0
*/

//*******************Declaration*******************//
	wire 							cin_temp ;
	wire							cout_temp;
	wire							final_cin;
	wire [WIDTH-1:0]	result_temp;
	wire [WIDTH-1:0]	and_output;
	wire [WIDTH-1:0]	or_output;
	wire [WIDTH-1:0]  xor_output;
	wire [WIDTH-1:0]	sll_output;
	wire [WIDTH-1:0]	srl_output;
	wire [WIDTH-1:0]	sra_output;

	assign cin_temp 	= alu_op_i[0] | alu_op_i[3];
	assign and_output = operand_a_i & operand_b_i;
	assign or_output	= operand_a_i | operand_b_i;
	assign xor_output = operand_a_i ^ operand_b_i;
	
//*************************************************//

//*************************************************//

//*******************Module**************************//
	add_subtract_32bits 	add_sub (.x_i(operand_a_i), .y_i(operand_b_i), .cin_i(cin_temp), .s_o(result_temp), .cout_o(cout_temp), .final_cin_o(final_cin));
	left_shift_unsigned 	sll     (.a_i(operand_a_i), .b_i(operand_b_i[4:0]), .y_o(sll_output));
	right_shift_unsigned 	srl			(.a_i(operand_a_i), .b_i(operand_b_i[4:0]), .y_o(srl_output));
	right_shift_signed  	sra			(.a_i(operand_a_i), .b_i(operand_b_i[4:0]), .y_o(sra_output));
	Mux16to1							OutputSelect(
		.d_i0(result_temp),
		.d_i1(result_temp),
		.d_i2(and_output),
		.d_i3(or_output),
		.d_i4(xor_output),
		.d_i5(sll_output),
		.d_i6(srl_output),
		.d_i7(sra_output),
		.d_i8({31'b0, result_temp[WIDTH-1] ^ (cout_temp) ^ final_cin}),
		.d_i9({31'b0, cout_temp}),
		.d_i10('0),
		.d_i11('0),
		.d_i12('0),
		.d_i13('0),
		.d_i14('0),
		.d_i15('0),
		.s_i(alu_op_i),
		.y_o(result_o)
	);
//*************************************************//
endmodule
