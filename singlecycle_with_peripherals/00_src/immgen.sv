module immgen #(
  parameter WIDTH 		= 32
)(
	input 	wire 	[WIDTH-1:0] instruction_i,
	input		wire							sign_signal_i,
	output	reg		[WIDTH-1:0] immout_o

);

//*******************Declaration*******************//
	wire [6:0] 				opcode;
	wire 	   					sign;

	assign opcode 	= instruction_i[6:0];
	assign sign			= sign_signal_i				? 1'b0 							: instruction_i[31];
//*************************************************//

//*******************Combinational Logic*******************//
	always_comb begin : outputsignal
		case(opcode)
			// I-Type
			7'b0010011,						// OP-IMM
			7'b1100111,						// JALR
			7'b0000011	: begin		// LOAD
				immout_o = {{20{sign}}, instruction_i[31:20]};
			end
			// S-Type
			7'b0100011	: begin	// STORE
				immout_o = {{20{sign}}, instruction_i[31:25], instruction_i[11:7]};
			end
			// B-Type
			7'b1100011	: begin	// BRANCH
				immout_o = {{19{sign}}, instruction_i[31], instruction_i[7], instruction_i[30:25], instruction_i[11:8], 1'b0};
			end
			// U-Type
			7'b0110111,					// LUI
			7'b0010111	: begin	// AUIPC
			 	immout_o = {instruction_i[31:12], {12{1'b0}}};
			end
			// J-Type
			7'b1101111	: begin	// JAL
				immout_o = {{11{sign}}, instruction_i[31], instruction_i[19:12], instruction_i[20], instruction_i[30:21], 1'b0};
			end
			default : begin
				immout_o = '0;
			end
		endcase
	end	
//********************************************************//

endmodule
