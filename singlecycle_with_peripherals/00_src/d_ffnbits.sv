module d_ffnbits #(
	parameter WIDTH = 8
)(
	input  wire [WIDTH-1:0] i_d,
	input  wire             i_clk,
	input  wire             i_rst,
	input  wire             i_en,
	output logic [WIDTH-1:0] o_q
);

	always_ff @(posedge i_clk) begin
		if (i_rst)          o_q <= '0;
		else if (i_en)      o_q <= i_d;
	end

endmodule