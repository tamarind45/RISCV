module programcounter #(
  parameter WIDTH    = 32,
  parameter RESET_PC = 32'h8000_0000
)(
  input  wire             rst_ni,
  input  wire             clk_i,
  input  wire [WIDTH-1:0] pc_next_i,
	input		wire						en_i,
  output reg  [WIDTH-1:0] pc_o
);

  always_ff @(posedge clk_i or negedge rst_ni) begin : outputsignal
    if (~rst_ni) pc_o <= RESET_PC;
	else if (en_i) pc_o <= pc_next_i; 
  end

endmodule