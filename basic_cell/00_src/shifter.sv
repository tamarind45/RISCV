module shifter #(
    parameter WIDTH = 32
)(
    input  wire [WIDTH-1:0] i_data,
    input  wire [      4:0] i_shamt,
    input  wire [      1:0] i_mode,
    output reg  [WIDTH-1:0] o_data
);

//*******************Declaration*******************//
    wire [WIDTH-1:0] srl_result; 
    wire [WIDTH-1:0] sll_result; 
    wire [WIDTH-1:0] sra_result; 

//*************************************************//

//*******************Combinational Logic*************//
    always_comb begin
        case (i_mode)
            2'b00:   o_data = srl_result; 
            2'b01:   o_data = sll_result; 
            2'b10:   o_data = sra_result; 
            2'b11:   o_data = '0;         
            default: o_data = '0;
        endcase
    end

//*************************************************//

//*******************Module**************************//
    right_shift_unsigned srl_inst (
        .a_i(i_data),
        .b_i(i_shamt),
        .y_o(srl_result)
    );

    left_shift_unsigned sll_inst (
        .a_i(i_data),
        .b_i(i_shamt),
        .y_o(sll_result)
    );

    right_shift_signed sra_inst (
        .a_i(i_data),
        .b_i(i_shamt),
        .y_o(sra_result)
    );

//*************************************************//

endmodule