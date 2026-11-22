module brc #(
    parameter WIDTH = 32
)(
  input   wire	[WIDTH-1:0] operand_a_i,
  input   wire	[WIDTH-1:0] operand_b_i,
  output  reg               zero_o,
	output  reg								less_signed_o,
	output	reg								less_unsigned_o  
);
//*******************Declaration*******************//
	wire 								final_cin_temp;
	wire								cout_temp;
	wire  							v_temp;
	wire	[WIDTH-1:0]		result_temp;

	assign less_unsigned_o 	= cout_temp;
	assign v_temp						= final_cin_temp ^ cout_temp;
	assign less_signed_o		= result_temp[31] ^ v_temp;
	assign zero_o						= ~|result_temp;
//*************************************************//

//*******************Module**************************//
	add_subtract_32bits 	add_sub (.x_i(operand_a_i), .y_i(operand_b_i), .cin_i(1'b1), .s_o(result_temp), .cout_o(cout_temp), .final_cin_o(final_cin_temp));
//*************************************************//
endmodule