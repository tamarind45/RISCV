module Decoder2to4(
	input  wire  [1:0] d_i,
	output reg   [3:0] y_o
);

always_comb begin : outputsignal
	y_o[0] = ~d_i[1] & ~d_i[0];
	y_o[1] = ~d_i[1] &  d_i[0];
	y_o[2] =  d_i[1] & ~d_i[0];
	y_o[3] =  d_i[1] &  d_i[0];
end

endmodule