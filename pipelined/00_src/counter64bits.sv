module counter64bits (
    input  wire        i_clk,
    input  wire        i_rst,
    input  wire        i_clr,
    input  wire        i_en,
    output wire [63:0] o_count
);

//*******************Declaration*******************//
    wire [63:0] q_temp;
    wire [63:0] qn_temp;
    wire [63:1] carry_temp;
//*************************************************//

//*******************Combinational Logic*************//
    assign o_count       = q_temp;

    assign carry_temp[1] = q_temp[0];
    assign carry_temp[2] = carry_temp[1] & q_temp[1];
    assign carry_temp[3] = carry_temp[2] & q_temp[2];
    assign carry_temp[4] = carry_temp[3] & q_temp[3];
    assign carry_temp[5] = carry_temp[4] & q_temp[4];
    assign carry_temp[6] = carry_temp[5] & q_temp[5];
    assign carry_temp[7] = carry_temp[6] & q_temp[6];
    assign carry_temp[8] = carry_temp[7] & q_temp[7];
    assign carry_temp[9] = carry_temp[8] & q_temp[8];
    assign carry_temp[10] = carry_temp[9] & q_temp[9];
    assign carry_temp[11] = carry_temp[10] & q_temp[10];
    assign carry_temp[12] = carry_temp[11] & q_temp[11];
    assign carry_temp[13] = carry_temp[12] & q_temp[12];
    assign carry_temp[14] = carry_temp[13] & q_temp[13];
    assign carry_temp[15] = carry_temp[14] & q_temp[14];
    assign carry_temp[16] = carry_temp[15] & q_temp[15];
    assign carry_temp[17] = carry_temp[16] & q_temp[16];
    assign carry_temp[18] = carry_temp[17] & q_temp[17];
    assign carry_temp[19] = carry_temp[18] & q_temp[18];
    assign carry_temp[20] = carry_temp[19] & q_temp[19];
    assign carry_temp[21] = carry_temp[20] & q_temp[20];
    assign carry_temp[22] = carry_temp[21] & q_temp[21];
    assign carry_temp[23] = carry_temp[22] & q_temp[22];
    assign carry_temp[24] = carry_temp[23] & q_temp[23];
    assign carry_temp[25] = carry_temp[24] & q_temp[24];
    assign carry_temp[26] = carry_temp[25] & q_temp[25];
    assign carry_temp[27] = carry_temp[26] & q_temp[26];
    assign carry_temp[28] = carry_temp[27] & q_temp[27];
    assign carry_temp[29] = carry_temp[28] & q_temp[28];
    assign carry_temp[30] = carry_temp[29] & q_temp[29];
    assign carry_temp[31] = carry_temp[30] & q_temp[30];
    assign carry_temp[32] = carry_temp[31] & q_temp[31];
    assign carry_temp[33] = carry_temp[32] & q_temp[32];
    assign carry_temp[34] = carry_temp[33] & q_temp[33];
    assign carry_temp[35] = carry_temp[34] & q_temp[34];
    assign carry_temp[36] = carry_temp[35] & q_temp[35];
    assign carry_temp[37] = carry_temp[36] & q_temp[36];
    assign carry_temp[38] = carry_temp[37] & q_temp[37];
    assign carry_temp[39] = carry_temp[38] & q_temp[38];
    assign carry_temp[40] = carry_temp[39] & q_temp[39];
    assign carry_temp[41] = carry_temp[40] & q_temp[40];
    assign carry_temp[42] = carry_temp[41] & q_temp[41];
    assign carry_temp[43] = carry_temp[42] & q_temp[42];
    assign carry_temp[44] = carry_temp[43] & q_temp[43];
    assign carry_temp[45] = carry_temp[44] & q_temp[44];
    assign carry_temp[46] = carry_temp[45] & q_temp[45];
    assign carry_temp[47] = carry_temp[46] & q_temp[46];
    assign carry_temp[48] = carry_temp[47] & q_temp[47];
    assign carry_temp[49] = carry_temp[48] & q_temp[48];
    assign carry_temp[50] = carry_temp[49] & q_temp[49];
    assign carry_temp[51] = carry_temp[50] & q_temp[50];
    assign carry_temp[52] = carry_temp[51] & q_temp[51];
    assign carry_temp[53] = carry_temp[52] & q_temp[52];
    assign carry_temp[54] = carry_temp[53] & q_temp[53];
    assign carry_temp[55] = carry_temp[54] & q_temp[54];
    assign carry_temp[56] = carry_temp[55] & q_temp[55];
    assign carry_temp[57] = carry_temp[56] & q_temp[56];
    assign carry_temp[58] = carry_temp[57] & q_temp[57];
    assign carry_temp[59] = carry_temp[58] & q_temp[58];
    assign carry_temp[60] = carry_temp[59] & q_temp[59];
    assign carry_temp[61] = carry_temp[60] & q_temp[60];
    assign carry_temp[62] = carry_temp[61] & q_temp[61];
    assign carry_temp[63] = carry_temp[62] & q_temp[62];
//*************************************************//

//*******************Module**************************//
    t_ff1bitenclr bit0  (.i_t(1'b1),          .i_clk(i_clk), .i_rst(i_rst), .i_clr(i_clr), .i_en(i_en), .o_q(q_temp[0]),  .o_nq(qn_temp[0]));
    t_ff1bitenclr bit1  (.i_t(carry_temp[1]), .i_clk(i_clk), .i_rst(i_rst), .i_clr(i_clr), .i_en(i_en), .o_q(q_temp[1]), .o_nq(qn_temp[1]));
    t_ff1bitenclr bit2  (.i_t(carry_temp[2]), .i_clk(i_clk), .i_rst(i_rst), .i_clr(i_clr), .i_en(i_en), .o_q(q_temp[2]), .o_nq(qn_temp[2]));
    t_ff1bitenclr bit3  (.i_t(carry_temp[3]), .i_clk(i_clk), .i_rst(i_rst), .i_clr(i_clr), .i_en(i_en), .o_q(q_temp[3]), .o_nq(qn_temp[3]));
    t_ff1bitenclr bit4  (.i_t(carry_temp[4]), .i_clk(i_clk), .i_rst(i_rst), .i_clr(i_clr), .i_en(i_en), .o_q(q_temp[4]), .o_nq(qn_temp[4]));
    t_ff1bitenclr bit5  (.i_t(carry_temp[5]), .i_clk(i_clk), .i_rst(i_rst), .i_clr(i_clr), .i_en(i_en), .o_q(q_temp[5]), .o_nq(qn_temp[5]));
    t_ff1bitenclr bit6  (.i_t(carry_temp[6]), .i_clk(i_clk), .i_rst(i_rst), .i_clr(i_clr), .i_en(i_en), .o_q(q_temp[6]), .o_nq(qn_temp[6]));
    t_ff1bitenclr bit7  (.i_t(carry_temp[7]), .i_clk(i_clk), .i_rst(i_rst), .i_clr(i_clr), .i_en(i_en), .o_q(q_temp[7]), .o_nq(qn_temp[7]));
    t_ff1bitenclr bit8  (.i_t(carry_temp[8]), .i_clk(i_clk), .i_rst(i_rst), .i_clr(i_clr), .i_en(i_en), .o_q(q_temp[8]), .o_nq(qn_temp[8]));
    t_ff1bitenclr bit9  (.i_t(carry_temp[9]), .i_clk(i_clk), .i_rst(i_rst), .i_clr(i_clr), .i_en(i_en), .o_q(q_temp[9]), .o_nq(qn_temp[9]));
    t_ff1bitenclr bit10 (.i_t(carry_temp[10]), .i_clk(i_clk), .i_rst(i_rst), .i_clr(i_clr), .i_en(i_en), .o_q(q_temp[10]), .o_nq(qn_temp[10]));
    t_ff1bitenclr bit11 (.i_t(carry_temp[11]), .i_clk(i_clk), .i_rst(i_rst), .i_clr(i_clr), .i_en(i_en), .o_q(q_temp[11]), .o_nq(qn_temp[11]));
    t_ff1bitenclr bit12 (.i_t(carry_temp[12]), .i_clk(i_clk), .i_rst(i_rst), .i_clr(i_clr), .i_en(i_en), .o_q(q_temp[12]), .o_nq(qn_temp[12]));
    t_ff1bitenclr bit13 (.i_t(carry_temp[13]), .i_clk(i_clk), .i_rst(i_rst), .i_clr(i_clr), .i_en(i_en), .o_q(q_temp[13]), .o_nq(qn_temp[13]));
    t_ff1bitenclr bit14 (.i_t(carry_temp[14]), .i_clk(i_clk), .i_rst(i_rst), .i_clr(i_clr), .i_en(i_en), .o_q(q_temp[14]), .o_nq(qn_temp[14]));
    t_ff1bitenclr bit15 (.i_t(carry_temp[15]), .i_clk(i_clk), .i_rst(i_rst), .i_clr(i_clr), .i_en(i_en), .o_q(q_temp[15]), .o_nq(qn_temp[15]));
    t_ff1bitenclr bit16 (.i_t(carry_temp[16]), .i_clk(i_clk), .i_rst(i_rst), .i_clr(i_clr), .i_en(i_en), .o_q(q_temp[16]), .o_nq(qn_temp[16]));
    t_ff1bitenclr bit17 (.i_t(carry_temp[17]), .i_clk(i_clk), .i_rst(i_rst), .i_clr(i_clr), .i_en(i_en), .o_q(q_temp[17]), .o_nq(qn_temp[17]));
    t_ff1bitenclr bit18 (.i_t(carry_temp[18]), .i_clk(i_clk), .i_rst(i_rst), .i_clr(i_clr), .i_en(i_en), .o_q(q_temp[18]), .o_nq(qn_temp[18]));
    t_ff1bitenclr bit19 (.i_t(carry_temp[19]), .i_clk(i_clk), .i_rst(i_rst), .i_clr(i_clr), .i_en(i_en), .o_q(q_temp[19]), .o_nq(qn_temp[19]));
    t_ff1bitenclr bit20 (.i_t(carry_temp[20]), .i_clk(i_clk), .i_rst(i_rst), .i_clr(i_clr), .i_en(i_en), .o_q(q_temp[20]), .o_nq(qn_temp[20]));
    t_ff1bitenclr bit21 (.i_t(carry_temp[21]), .i_clk(i_clk), .i_rst(i_rst), .i_clr(i_clr), .i_en(i_en), .o_q(q_temp[21]), .o_nq(qn_temp[21]));
    t_ff1bitenclr bit22 (.i_t(carry_temp[22]), .i_clk(i_clk), .i_rst(i_rst), .i_clr(i_clr), .i_en(i_en), .o_q(q_temp[22]), .o_nq(qn_temp[22]));
    t_ff1bitenclr bit23 (.i_t(carry_temp[23]), .i_clk(i_clk), .i_rst(i_rst), .i_clr(i_clr), .i_en(i_en), .o_q(q_temp[23]), .o_nq(qn_temp[23]));
    t_ff1bitenclr bit24 (.i_t(carry_temp[24]), .i_clk(i_clk), .i_rst(i_rst), .i_clr(i_clr), .i_en(i_en), .o_q(q_temp[24]), .o_nq(qn_temp[24]));
    t_ff1bitenclr bit25 (.i_t(carry_temp[25]), .i_clk(i_clk), .i_rst(i_rst), .i_clr(i_clr), .i_en(i_en), .o_q(q_temp[25]), .o_nq(qn_temp[25]));
    t_ff1bitenclr bit26 (.i_t(carry_temp[26]), .i_clk(i_clk), .i_rst(i_rst), .i_clr(i_clr), .i_en(i_en), .o_q(q_temp[26]), .o_nq(qn_temp[26]));
    t_ff1bitenclr bit27 (.i_t(carry_temp[27]), .i_clk(i_clk), .i_rst(i_rst), .i_clr(i_clr), .i_en(i_en), .o_q(q_temp[27]), .o_nq(qn_temp[27]));
    t_ff1bitenclr bit28 (.i_t(carry_temp[28]), .i_clk(i_clk), .i_rst(i_rst), .i_clr(i_clr), .i_en(i_en), .o_q(q_temp[28]), .o_nq(qn_temp[28]));
    t_ff1bitenclr bit29 (.i_t(carry_temp[29]), .i_clk(i_clk), .i_rst(i_rst), .i_clr(i_clr), .i_en(i_en), .o_q(q_temp[29]), .o_nq(qn_temp[29]));
    t_ff1bitenclr bit30 (.i_t(carry_temp[30]), .i_clk(i_clk), .i_rst(i_rst), .i_clr(i_clr), .i_en(i_en), .o_q(q_temp[30]), .o_nq(qn_temp[30]));
    t_ff1bitenclr bit31 (.i_t(carry_temp[31]), .i_clk(i_clk), .i_rst(i_rst), .i_clr(i_clr), .i_en(i_en), .o_q(q_temp[31]), .o_nq(qn_temp[31]));
    t_ff1bitenclr bit32 (.i_t(carry_temp[32]), .i_clk(i_clk), .i_rst(i_rst), .i_clr(i_clr), .i_en(i_en), .o_q(q_temp[32]), .o_nq(qn_temp[32]));
    t_ff1bitenclr bit33 (.i_t(carry_temp[33]), .i_clk(i_clk), .i_rst(i_rst), .i_clr(i_clr), .i_en(i_en), .o_q(q_temp[33]), .o_nq(qn_temp[33]));
    t_ff1bitenclr bit34 (.i_t(carry_temp[34]), .i_clk(i_clk), .i_rst(i_rst), .i_clr(i_clr), .i_en(i_en), .o_q(q_temp[34]), .o_nq(qn_temp[34]));
    t_ff1bitenclr bit35 (.i_t(carry_temp[35]), .i_clk(i_clk), .i_rst(i_rst), .i_clr(i_clr), .i_en(i_en), .o_q(q_temp[35]), .o_nq(qn_temp[35]));
    t_ff1bitenclr bit36 (.i_t(carry_temp[36]), .i_clk(i_clk), .i_rst(i_rst), .i_clr(i_clr), .i_en(i_en), .o_q(q_temp[36]), .o_nq(qn_temp[36]));
    t_ff1bitenclr bit37 (.i_t(carry_temp[37]), .i_clk(i_clk), .i_rst(i_rst), .i_clr(i_clr), .i_en(i_en), .o_q(q_temp[37]), .o_nq(qn_temp[37]));
    t_ff1bitenclr bit38 (.i_t(carry_temp[38]), .i_clk(i_clk), .i_rst(i_rst), .i_clr(i_clr), .i_en(i_en), .o_q(q_temp[38]), .o_nq(qn_temp[38]));
    t_ff1bitenclr bit39 (.i_t(carry_temp[39]), .i_clk(i_clk), .i_rst(i_rst), .i_clr(i_clr), .i_en(i_en), .o_q(q_temp[39]), .o_nq(qn_temp[39]));
    t_ff1bitenclr bit40 (.i_t(carry_temp[40]), .i_clk(i_clk), .i_rst(i_rst), .i_clr(i_clr), .i_en(i_en), .o_q(q_temp[40]), .o_nq(qn_temp[40]));
    t_ff1bitenclr bit41 (.i_t(carry_temp[41]), .i_clk(i_clk), .i_rst(i_rst), .i_clr(i_clr), .i_en(i_en), .o_q(q_temp[41]), .o_nq(qn_temp[41]));
    t_ff1bitenclr bit42 (.i_t(carry_temp[42]), .i_clk(i_clk), .i_rst(i_rst), .i_clr(i_clr), .i_en(i_en), .o_q(q_temp[42]), .o_nq(qn_temp[42]));
    t_ff1bitenclr bit43 (.i_t(carry_temp[43]), .i_clk(i_clk), .i_rst(i_rst), .i_clr(i_clr), .i_en(i_en), .o_q(q_temp[43]), .o_nq(qn_temp[43]));
    t_ff1bitenclr bit44 (.i_t(carry_temp[44]), .i_clk(i_clk), .i_rst(i_rst), .i_clr(i_clr), .i_en(i_en), .o_q(q_temp[44]), .o_nq(qn_temp[44]));
    t_ff1bitenclr bit45 (.i_t(carry_temp[45]), .i_clk(i_clk), .i_rst(i_rst), .i_clr(i_clr), .i_en(i_en), .o_q(q_temp[45]), .o_nq(qn_temp[45]));
    t_ff1bitenclr bit46 (.i_t(carry_temp[46]), .i_clk(i_clk), .i_rst(i_rst), .i_clr(i_clr), .i_en(i_en), .o_q(q_temp[46]), .o_nq(qn_temp[46]));
    t_ff1bitenclr bit47 (.i_t(carry_temp[47]), .i_clk(i_clk), .i_rst(i_rst), .i_clr(i_clr), .i_en(i_en), .o_q(q_temp[47]), .o_nq(qn_temp[47]));
    t_ff1bitenclr bit48 (.i_t(carry_temp[48]), .i_clk(i_clk), .i_rst(i_rst), .i_clr(i_clr), .i_en(i_en), .o_q(q_temp[48]), .o_nq(qn_temp[48]));
    t_ff1bitenclr bit49 (.i_t(carry_temp[49]), .i_clk(i_clk), .i_rst(i_rst), .i_clr(i_clr), .i_en(i_en), .o_q(q_temp[49]), .o_nq(qn_temp[49]));
    t_ff1bitenclr bit50 (.i_t(carry_temp[50]), .i_clk(i_clk), .i_rst(i_rst), .i_clr(i_clr), .i_en(i_en), .o_q(q_temp[50]), .o_nq(qn_temp[50]));
    t_ff1bitenclr bit51 (.i_t(carry_temp[51]), .i_clk(i_clk), .i_rst(i_rst), .i_clr(i_clr), .i_en(i_en), .o_q(q_temp[51]), .o_nq(qn_temp[51]));
    t_ff1bitenclr bit52 (.i_t(carry_temp[52]), .i_clk(i_clk), .i_rst(i_rst), .i_clr(i_clr), .i_en(i_en), .o_q(q_temp[52]), .o_nq(qn_temp[52]));
    t_ff1bitenclr bit53 (.i_t(carry_temp[53]), .i_clk(i_clk), .i_rst(i_rst), .i_clr(i_clr), .i_en(i_en), .o_q(q_temp[53]), .o_nq(qn_temp[53]));
    t_ff1bitenclr bit54 (.i_t(carry_temp[54]), .i_clk(i_clk), .i_rst(i_rst), .i_clr(i_clr), .i_en(i_en), .o_q(q_temp[54]), .o_nq(qn_temp[54]));
    t_ff1bitenclr bit55 (.i_t(carry_temp[55]), .i_clk(i_clk), .i_rst(i_rst), .i_clr(i_clr), .i_en(i_en), .o_q(q_temp[55]), .o_nq(qn_temp[55]));
    t_ff1bitenclr bit56 (.i_t(carry_temp[56]), .i_clk(i_clk), .i_rst(i_rst), .i_clr(i_clr), .i_en(i_en), .o_q(q_temp[56]), .o_nq(qn_temp[56]));
    t_ff1bitenclr bit57 (.i_t(carry_temp[57]), .i_clk(i_clk), .i_rst(i_rst), .i_clr(i_clr), .i_en(i_en), .o_q(q_temp[57]), .o_nq(qn_temp[57]));
    t_ff1bitenclr bit58 (.i_t(carry_temp[58]), .i_clk(i_clk), .i_rst(i_rst), .i_clr(i_clr), .i_en(i_en), .o_q(q_temp[58]), .o_nq(qn_temp[58]));
    t_ff1bitenclr bit59 (.i_t(carry_temp[59]), .i_clk(i_clk), .i_rst(i_rst), .i_clr(i_clr), .i_en(i_en), .o_q(q_temp[59]), .o_nq(qn_temp[59]));
    t_ff1bitenclr bit60 (.i_t(carry_temp[60]), .i_clk(i_clk), .i_rst(i_rst), .i_clr(i_clr), .i_en(i_en), .o_q(q_temp[60]), .o_nq(qn_temp[60]));
    t_ff1bitenclr bit61 (.i_t(carry_temp[61]), .i_clk(i_clk), .i_rst(i_rst), .i_clr(i_clr), .i_en(i_en), .o_q(q_temp[61]), .o_nq(qn_temp[61]));
    t_ff1bitenclr bit62 (.i_t(carry_temp[62]), .i_clk(i_clk), .i_rst(i_rst), .i_clr(i_clr), .i_en(i_en), .o_q(q_temp[62]), .o_nq(qn_temp[62]));
    t_ff1bitenclr bit63 (.i_t(carry_temp[63]), .i_clk(i_clk), .i_rst(i_rst), .i_clr(i_clr), .i_en(i_en), .o_q(q_temp[63]), .o_nq(qn_temp[63]));
//*************************************************//

endmodule