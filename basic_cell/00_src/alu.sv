module alu #(
  parameter WIDTH = 32
)(
  input  wire [WIDTH-1:0] i_op_a,
  input  wire [WIDTH-1:0] i_op_b,
  input  wire [      3:0] i_alu_op,
  output reg  [WIDTH-1:0] o_alu_data
);

/* i_alu_op Encoding (Theo bảng ALU operations)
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

	wire [WIDTH-1:0]	adder_result;
	wire 							subbit;
	wire							signadd;
	wire							flag;
	wire [WIDTH-1:0]	and_output;
	wire [WIDTH-1:0]	or_output;
	wire [WIDTH-1:0]  xor_output;
	wire [WIDTH-1:0]  shift_output;
	wire [			1:0]	shiftmode;

	assign subbit 			= i_alu_op[3] | i_alu_op[0];			// SUB when A-b, SLT, SLTU
	assign signadd			= i_alu_op[3] & i_alu_op[0];			// only unsigned when SLTU
	assign and_output		= i_op_a & i_op_b;
	assign or_output		= i_op_a | i_op_b;
	assign xor_output		= i_op_a ^ i_op_b;

	assign shiftmode		= {(i_alu_op[1] & i_alu_op[0]), (~i_alu_op[1] & i_alu_op[0])}; // use 2 LSB bits to check

//*************************************************//

//*******************Combinational Logic*************//

	always_comb begin : outputsignal
		case (i_alu_op)
			4'b0000,
			4'b0001 : o_alu_data = adder_result;
			4'b0010	: o_alu_data = and_output;
			4'b0011	: o_alu_data = or_output;
			4'b0100 : o_alu_data = xor_output;
			4'b0101,
			4'b0110, 
			4'b0111 : o_alu_data = shift_output;
			4'b1000, 
			4'b1001	: o_alu_data = {31'b0, flag};
			default : o_alu_data = '0;
		endcase
	end

//*************************************************//

//*******************Module**************************//

	adder 	addsub 	(.i_a(i_op_a), .i_b(i_op_b), .i_sub(subbit), .i_unsigned(signadd), .o_sum(adder_result), .o_cout(flag));
	shifter shift		(.i_data(i_op_a), .i_shamt(i_op_b[4:0]), .i_mode(shiftmode), .o_data(shift_output));

//*************************************************//

endmodule