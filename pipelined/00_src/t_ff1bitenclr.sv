module t_ff1bitenclr (
    input  wire  i_t,
    input  wire  i_clk,
    input  wire  i_rst,
    input  wire  i_clr,
    input  wire  i_en,
    output wire  o_q,
    output wire  o_nq
);

//*******************Declaration*******************//
    wire d_temp;
    wire rst_temp;
//*************************************************//

//*******************Combinational Logic*************//
    assign d_temp   = i_t ^ o_q;
    assign rst_temp = i_rst | i_clr;
    assign o_nq     = ~o_q;
//*************************************************//

//*******************Module**************************//
    d_ffnbits #(.WIDTH(1)) d_ff_inst (
        .i_d(d_temp),
        .i_clk(i_clk),
        .i_rst(rst_temp),
        .i_en(i_en),
        .o_q(o_q)
    );
//*************************************************//

endmodule