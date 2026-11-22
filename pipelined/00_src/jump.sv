module jump #(
  parameter WIDTH = 32
)(
	input		wire	[2:0]		branch_signal_i,
	input		wire					zero_i,
	input		wire					less_signed_i,
	input		wire					less_unsigned_i,
	output	reg						jump_signal_o
);
/* branch_signal_i note
000 - zero 							- beq
001 - not zero 					- bne
010 - less signed 			- blt
011 - not less signed 	- bge
100 - less unsigned			- bltu
101 - not less unsigned - bgeu
110 - jump without cond - jal, jalr
111 - dont jump
*/
//*******************Combinational Logic*******************//

always_comb begin : outputsignal
	jump_signal_o = (zero_i 					& 	~|branch_signal_i                                                       ) |
									(~zero_i 					&		~branch_signal_i[2]		&		~branch_signal_i[1]		&		 branch_signal_i[0]	) |
									(less_signed_i 		&		~branch_signal_i[2]		&		 branch_signal_i[1]		&		~branch_signal_i[0]	) |
									(~less_signed_i 	&		~branch_signal_i[2]		&		 branch_signal_i[1]		&		 branch_signal_i[0]	) |
									(less_unsigned_i 	&		 branch_signal_i[2]		&		~branch_signal_i[1]		&		~branch_signal_i[0]	) |
									(~less_unsigned_i &		 branch_signal_i[2]		&		~branch_signal_i[1]		&		 branch_signal_i[0]	) |
									(											 branch_signal_i[2]		&		 branch_signal_i[1]		&		~branch_signal_i[0]	); 
end

//*********************************************************//

endmodule