module regfile #(
  parameter WIDTH       = 32,
  parameter REG_NUM_D = 32,
  parameter REG_NUM_B = 5
)(
  input  wire                 i_clk,
  input  wire                 i_rstn,
  input  wire [REG_NUM_B-1:0] i_rs1_addr,
  input  wire [REG_NUM_B-1:0] i_rs2_addr,
  input  wire [REG_NUM_B-1:0] i_rd_addr,
  input  wire [WIDTH-1:0]     i_rd_data,
  input  wire                 i_rd_wren,
  output reg  [WIDTH-1:0]     o_rs1_data,
  output reg  [WIDTH-1:0]     o_rs2_data
);

//*******************Declaration*******************//
  reg [WIDTH-1:0]      register [REG_NUM_D-1:0];
  wire [REG_NUM_D-1:0] en_temp_o;
//*************************************************//

//*******************Combinational Logic*******************//

//********************************************************//

//*******************Sequential Logic*******************//
  always_ff @(posedge i_clk or negedge i_rstn) begin
    if (~i_rstn) begin
      for (int i = 0; i < REG_NUM_D; i++) begin
          register[i] <= '0;
      end
    end else begin
      for (int i = 1; i < REG_NUM_D; i++) begin
        if (en_temp_o[i] && i_rd_wren) begin
          register[i] <= i_rd_data;
        end
      end
    end
  end
//******************************************************//

//***********************Module*************************//
  Decoder5to32 Dec (.d_i(i_rd_addr), .y_o(en_temp_o));
  Mux32to1     Mux1 (.d_i(register), .s_i(i_rs1_addr), .y_o(o_rs1_data));
  Mux32to1     Mux2 (.d_i(register), .s_i(i_rs2_addr), .y_o(o_rs2_data));
//******************************************************//
endmodule