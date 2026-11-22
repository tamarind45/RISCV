module bpu #(
  parameter CAPACITY = 5,
  parameter WIDTH    = 32,
  parameter REGNUM   = 32,  // 5 bit capacity => 32 register
  parameter TAG_WIDTH= 25
)(
  input  wire                 clk_i,
  input  wire  [WIDTH-1:0]    pc_i,
  input  wire  [WIDTH-1:0]    pc_update_i,
  input  wire  [WIDTH-1:0]    pc_target_i,
  input  wire                 br_result_i,
  input  wire                 update_en_i,

  output logic [WIDTH-1:0]    pc_target_o,
  output logic                predict_o,
  output logic                valid_o
);

//====================================DECLARATION==============================================================//

  // Mở rộng bộ nhớ thanh ghi để chứa Tag
  // [31:0]            : Target PC
  // [32]              : Valid bit (cũ)
  // [34:33]           : State FSM
  // [TAG_WIDTH+34:35] : Tag PC

  reg     [34+TAG_WIDTH:0]    register [REGNUM-1:0] = '{default: '0}; 

  wire    [CAPACITY-1:0]      low_portion_pc_current;
  wire    [CAPACITY-1:0]      low_portion_pc_update;

  reg     [1:0]               current_state[REGNUM-1:0];
  reg     [TAG_WIDTH-1:0]     current_tag;

  wire    [REGNUM-1:0]        reg_temp_current;
  wire    [REGNUM-1:0]        reg_temp_update;

  assign low_portion_pc_current = pc_i[CAPACITY+2-1:2];
  assign low_portion_pc_update  = pc_update_i[CAPACITY+2-1:2];

//============================================================================================================//

//====================================COMBINATIONAL LOGIC=====================================================//

  always_comb begin : out_signal
    pc_target_o = '0;
    valid_o     = 1'b0;
    predict_o   = 1'b0;
    for (int i = 0; i < REGNUM; i++) begin
      current_state[i] = register[i][34:33];
      if (reg_temp_current[i]) begin
        pc_target_o = register[i][31:0];
        valid_o     = register[i][32] & ~|(register[i][34+TAG_WIDTH:35] ^ pc_i[31:CAPACITY+2] );
        predict_o   = register[i][33];
      end
    end
  end

//============================================================================================================//

//=====================================SEQUENTIAL LOGIC=======================================================//

  always_ff @(posedge clk_i) begin
    if (update_en_i) begin
      for (int i = 0; i < REGNUM; i++) begin
        if (reg_temp_update[i]) begin
          register[i][31:0]             = pc_target_i;
          register[i][32]               = 1'b1;
          register[i][33]               = (current_state[i][0] &  current_state[i][1]) | (current_state[i][0] & br_result_i) | ( current_state[i][1] & br_result_i);
          register[i][34]               = (current_state[i][0] & ~current_state[i][1]) | (current_state[i][0] & br_result_i) | (~current_state[i][1] & br_result_i);
          register[i][34+TAG_WIDTH:35]  = pc_update_i[31:CAPACITY+2];
        end
      end
    end
  end

//============================================================================================================//

//*******************Module**************************//

  Decoder5to32 Decoder2 (.d_i(low_portion_pc_current), .y_o(reg_temp_current));
  Decoder5to32 Decoder1 (.d_i(low_portion_pc_update), .y_o(reg_temp_update));

//*************************************************//
endmodule