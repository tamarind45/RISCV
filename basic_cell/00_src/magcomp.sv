module magcomp #(
    parameter WIDTH = 32
)(
  input   wire [WIDTH-1:0] i_a,
  input   wire [WIDTH-1:0] i_b,
  input   wire             i_unsigned,
  output  reg              o_eq,
  output  reg              o_lt,
  output  reg              o_gt
);
//*******************Declaration*******************//
  wire [WIDTH-1:0] result_temp;
  wire             less_temp; 

  assign o_eq = ~|result_temp;
  assign o_lt = less_temp;
  assign o_gt = ~o_eq & ~o_lt;
//*************************************************//

//*******************Module**************************//
  adder compare (
    .i_a(i_a), 
    .i_b(i_b), 
    .i_sub(1'b1),             
    .i_unsigned(i_unsigned),  
    .o_sum(result_temp), 
    .o_cout(less_temp)        
  );
//*************************************************//
endmodule