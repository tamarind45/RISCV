`include "packedparam.sv"

module pipelined #(
  parameter WIDTH = 32
)(
  input  wire                 i_clk,
  input  wire                 i_rstn,
  output logic [WIDTH-1:0]    o_imem_addr,
  output logic                o_imem_en,
  input  wire  [WIDTH-1:0]    i_imem_rdata,
  output logic [WIDTH-1:0]    o_dmem_addr,
  output logic [WIDTH-1:0]    o_dmem_wdata,
  output logic [      3:0]    o_dmem_bmsk,
  output logic                o_dmem_wren,
  output logic                o_dmem_rden,
  input  wire  [WIDTH-1:0]    i_dmem_rdata,
  output logic                o_db_valid,
  output logic                o_db_branch,
  output logic                o_db_mispred
);

//====================================DECLARATION==============================================================//

  // Anh xa de khong bi sai ten module con
  wire clk_i  = i_clk;
  wire rst_ni = i_rstn;

  // IF Stage Wires
  wire  [WIDTH-1:0] if_pc;
  wire  [WIDTH-1:0] if_pc_next;
  wire  [WIDTH-1:0] if_pc_four;
  wire  [WIDTH-1:0] if_instruction;

  // BPU & Prediction Wires
  wire  [WIDTH-1:0] bpu_pc_target;
  wire              bpu_predict;
  wire              bpu_valid;
  wire              if_jump_signal;
  wire  [WIDTH-1:0] pc_pre;
  wire  [WIDTH-1:0] pc_recovery;
  wire              id_predict;
  wire              ex_predict;
  wire              ex_actual_branch;
  wire              ex_update_en;
  wire              fix_signal;
  wire  [WIDTH-1:0] ex_pc_four;
  wire  [WIDTH-1:0] ex_jump_target;   // alu_result voi bit 0 = 0 (JALR)
  wire              id_valid;      // controlunit: lenh hop le
  wire              ex_valid;
  wire              mem_valid;
  wire              wb_valid;

  // ID Stage Wires
  wire  [WIDTH-1:0] id_pc;
  wire  [WIDTH-1:0] id_instruction;
  wire              id_sign_signal;
  wire              id_wb_sel0;
  wire              id_wb_sel1;
  wire              id_mem_wr_en;
  wire              id_memtoreg;
  wire  [3:0]       id_alu_op;
  wire              id_op_a_sel;
  wire              id_op_b_sel;
  wire              id_rd_write_en;
  wire  [2:0]       id_br_signal;
  wire              id_mem_read_en;
  wire              id_hazard;
  wire              flush_or_hazard;
  wire  [WIDTH-1:0] id_rs1_data;
  wire  [WIDTH-1:0] id_rs2_data;
  wire  [WIDTH-1:0] id_immout;
  wire              id_forward_rs1;
  wire              id_forward_rs2;
  wire  [WIDTH-1:0] id_rs1_data_muxed;
  wire  [WIDTH-1:0] id_rs2_data_muxed;
  wire  [WIDTH-1:0] id_predicted_target; 

  // EX Stage Wires
  wire              ex_wb_sel0;
  wire              ex_wb_sel1;
  wire              ex_rd_write_en;
  wire              ex_memtoreg;
  wire              ex_mem_read_en;
  wire              ex_mem_wr_en;
  wire  [2:0]       ex_br_signal;
  wire  [3:0]       ex_alu_op;
  wire              ex_op_a_sel;
  wire              ex_op_b_sel;
  wire  [WIDTH-1:0] ex_pc;
  wire  [WIDTH-1:0] ex_rs1_data;
  wire  [WIDTH-1:0] ex_rs2_data;
  wire  [WIDTH-1:0] ex_immout;
  wire  [4:0]       ex_rs1_addr;
  wire  [4:0]       ex_rs2_addr;
  wire  [4:0]       ex_rd_addr_write;
  wire  [WIDTH-1:0] ex_instruction;
  wire  [1:0]       ex_forwardsela;
  wire  [1:0]       ex_forwardselb;
  wire  [WIDTH-1:0] ex_forward_a_out;
  wire  [WIDTH-1:0] ex_forward_b_out;
  wire  [WIDTH-1:0] ex_op_a;
  wire  [WIDTH-1:0] ex_op_b;
  wire  [WIDTH-1:0] ex_alu_result;
  wire              ex_zero;
  wire              ex_less_signed;
  wire              ex_less_unsigned;
  wire  [WIDTH-1:0] ex_predicted_target; 
  wire  [WIDTH-1:0] ex_alu_final_result;

  wire              ex_flushorhazard;

  // MEM Stage Wires
  wire              mem_wb_sel0;
  wire              mem_rd_write_en;
  wire              mem_memtoreg;
  wire              mem_mem_read_en;
  wire              mem_mem_wr_en;
  wire  [WIDTH-1:0] mem_pc;
  wire  [WIDTH-1:0] mem_alu_result;
  wire  [WIDTH-1:0] mem_forward_b_data;
  wire  [4:0]       mem_rd_addr_write;
  wire  [WIDTH-1:0] mem_instruction;
  wire  [WIDTH-1:0] mem_data_rd;

  wire              mem_flushorhazard;
  wire              mem_ctrl;
  wire              mem_fix;

  // WB Stage Wires
  wire              wb_wb_sel0;
  wire              wb_rd_write_en;
  wire              wb_memtoreg;
  wire  [WIDTH-1:0] wb_pc;
  wire  [WIDTH-1:0] wb_data_rd;
  wire  [WIDTH-1:0] wb_alu_result;
  wire  [4:0]       wb_rd_addr_write;
  wire  [WIDTH-1:0] wb_re_data;
  wire  [WIDTH-1:0] wb_rd_data;

  wire              wb_flushorhazard;
  wire              wb_ctrl;
  wire              wb_fix;

  // Assign IF logic
  assign if_jump_signal     = bpu_predict & bpu_valid;
  assign pc_pre             = if_jump_signal ? bpu_pc_target : if_pc_four;
  assign if_pc_next         = fix_signal ? pc_recovery : pc_pre;

  // Assign IMEM interface and committed-instruction valid
  assign o_imem_en          = ~id_hazard;
  assign o_imem_addr        = rst_ni ? if_pc_next : 32'h8000_0000;
  assign if_instruction     = i_imem_rdata;
  assign o_db_valid         = wb_valid;
  assign o_dmem_rden        = mem_mem_read_en;

  // Assign EX Branch Logic
  assign ex_update_en       = ~(ex_br_signal[0] & ex_br_signal[1] & ex_br_signal[2]);
  assign ex_jump_target     = {ex_alu_result[31:1], 1'b0};
  assign fix_signal         = (ex_predict ^ ex_actual_branch) | (ex_predict & |(ex_jump_target ^ ex_predicted_target));
  assign pc_recovery        = ex_actual_branch ? ex_jump_target : ex_pc_four;

  // Assign ID Hazard & Fix Flush OR Gate
  assign flush_or_hazard    = id_hazard | fix_signal;

  // Assign ID Forwarding MUX
  assign id_rs1_data_muxed  = id_forward_rs1 ? wb_rd_data : id_rs1_data;
  assign id_rs2_data_muxed  = id_forward_rs2 ? wb_rd_data : id_rs2_data;

  // Assign EX Forwarding & ALU Operand MUX
  assign ex_forward_a_out   = ex_forwardsela[1] ? (ex_forwardsela[0] ? wb_rd_data : mem_alu_result) : ex_rs1_data;
  assign ex_forward_b_out   = ex_forwardselb[1] ? (ex_forwardselb[0] ? wb_rd_data : mem_alu_result) : ex_rs2_data;
  assign ex_op_a            = ex_op_a_sel ? ex_pc : ex_forward_a_out;
  assign ex_op_b            = ex_op_b_sel ? ex_immout : ex_forward_b_out;
  assign ex_alu_final_result= ex_wb_sel1 ? ex_immout : (ex_wb_sel0 ? ex_pc_four : ex_alu_result);   // cause LUI will not use ALU result, so we get imm instead

  // Assign WB Writeback MUX
  assign wb_re_data         = wb_memtoreg ? wb_data_rd : wb_alu_result;
  assign wb_rd_data         = wb_re_data;   // JAL/JALR: pc+4 da duoc chon o EX (ex_alu_final_result)
  assign o_db_branch        = wb_ctrl;
  assign o_db_mispred       = wb_fix;

//============================================================================================================//

//==========================================MODULE============================================================//

  // IF Stage
  programcounter      pc_u      (.rst_ni(rst_ni), .clk_i(clk_i), .en_i(o_imem_en), .pc_next_i(if_pc_next), .pc_o(if_pc));
  add_subtract_32bits add_pc_if (.x_i(if_pc), .y_i(32'd4), .cin_i(1'b0), .s_o(if_pc_four), .cout_o(), .final_cin_o());
  bpu                 bpu_inst  (.clk_i(clk_i), .pc_i(if_pc), .pc_update_i(ex_pc), .pc_target_i(ex_jump_target), .br_result_i(ex_actual_branch), .update_en_i(ex_update_en), .pc_target_o(bpu_pc_target), .predict_o(bpu_predict), .valid_o(bpu_valid));
  
  // IF/ID Pipeline Register 
  ifid_reg            ifid      (.if_pc_i(if_pc), .if_instruction_i(if_instruction), .if_predict_i(if_jump_signal), .if_target_i(bpu_pc_target), .clk_i(clk_i), .en_i(~id_hazard), .rst_ni(rst_ni), .fix_i(fix_signal), .id_pc_o(id_pc), .id_instruction_o(id_instruction), .id_predict_o(id_predict), .id_target_o(id_predicted_target));

  // ID Stage
  controlunit         cu        (.instruction_i(id_instruction), .sign_signal_o(id_sign_signal), .wb_sel0_o(id_wb_sel0), .wb_sel1_o(id_wb_sel1), .mem_wr_en_o(id_mem_wr_en), .memtoreg_o(id_memtoreg), .alu_op_o(id_alu_op), .op_a_sel_o(id_op_a_sel), .op_b_sel_o(id_op_b_sel), .rd_write_en_o(id_rd_write_en), .br_signal_o(id_br_signal), .mem_read_en_o(id_mem_read_en), .o_valid(id_valid));
  regfile             regfile   (.rs1_addr_read_i(id_instruction[`RS1]), .rs2_addr_read_i(id_instruction[`RS2]), .rd_addr_write_i(wb_rd_addr_write), .rd_write_en_i(wb_rd_write_en), .rd_data_write_i(wb_rd_data), .clk_i(clk_i), .rst_ni(rst_ni), .rs1_data_read_o(id_rs1_data), .rs2_data_read_o(id_rs2_data));
  immgen              immgen    (.instruction_i(id_instruction), .sign_signal_i(id_sign_signal), .immout_o(id_immout));
  hdu                 hdu       (.ifid_rs1_i(id_instruction[`RS1]), .ifid_rs2_i(id_instruction[`RS2]), .idex_rd_i(ex_rd_addr_write), .ex_mem_read_en_i(ex_mem_read_en), .hazard_o(id_hazard));
  idforward #(5)      idfw_rs1  (.rd_addr_write_i(wb_rd_addr_write), .rs_addr_read_i(id_instruction[`RS1]), .rd_write_en_i(wb_rd_write_en), .forward_o(id_forward_rs1));
  idforward #(5)      idfw_rs2  (.rd_addr_write_i(wb_rd_addr_write), .rs_addr_read_i(id_instruction[`RS2]), .rd_write_en_i(wb_rd_write_en), .forward_o(id_forward_rs2));

  // ID/EX Pipeline Register 
  idex_reg            idex      (.ex_flushorhazard_o(ex_flushorhazard), .id_flushorhazard_i(flush_or_hazard), .fix_i(flush_or_hazard), .id_wb_sel0_i(id_wb_sel0), .id_wb_sel1_i(id_wb_sel1), .id_rd_write_en_i(id_rd_write_en), .id_memtoreg_i(id_memtoreg), .id_mem_read_en_i(id_mem_read_en), .id_mem_wr_en_i(id_mem_wr_en), .id_branch_signal_i(id_br_signal), .id_alu_op_i(id_alu_op), .id_op_a_sel_i(id_op_a_sel), .id_op_b_sel_i(id_op_b_sel), .id_predict_i(id_predict), .id_valid_i(id_valid), .id_pc_i(id_pc), .id_target_i(id_predicted_target), .id_rs1_data_read_i(id_rs1_data_muxed), .id_rs2_data_read_i(id_rs2_data_muxed), .id_immout_i(id_immout), .id_rs1_addr_read_i(id_instruction[`RS1]), .id_rs2_addr_read_i(id_instruction[`RS2]), .id_rd_addr_write_i(id_instruction[`RD]), .id_instruction_i(id_instruction), .clk_i(clk_i), .rst_ni(rst_ni), .ex_wb_sel0_o(ex_wb_sel0), .ex_wb_sel1_o(ex_wb_sel1), .ex_rd_write_en_o(ex_rd_write_en), .ex_memtoreg_o(ex_memtoreg), .ex_mem_read_en_o(ex_mem_read_en), .ex_mem_wr_en_o(ex_mem_wr_en), .ex_branch_signal_o(ex_br_signal), .ex_alu_op_o(ex_alu_op), .ex_op_a_sel_o(ex_op_a_sel), .ex_op_b_sel_o(ex_op_b_sel), .ex_predict_o(ex_predict), .ex_valid_o(ex_valid), .ex_pc_o(ex_pc), .ex_target_o(ex_predicted_target), .ex_rs1_data_read_o(ex_rs1_data), .ex_rs2_data_read_o(ex_rs2_data), .ex_immout_o(ex_immout), .ex_rs1_addr_read_o(ex_rs1_addr), .ex_rs2_addr_read_o(ex_rs2_addr), .ex_rd_addr_write_o(ex_rd_addr_write), .ex_instruction_o(ex_instruction));

  // EX Stage
  add_subtract_32bits add_pc_ex (.x_i(ex_pc), .y_i(32'd4), .cin_i(1'b0), .s_o(ex_pc_four), .cout_o(), .final_cin_o());
  forwardingunit      fw        (.idex_rs1_i(ex_rs1_addr), .idex_rs2_i(ex_rs2_addr), .exmem_rd_i(mem_rd_addr_write), .exmem_wb_en_i(mem_rd_write_en), .memwb_rd_i(wb_rd_addr_write), .memwb_wb_en_i(wb_rd_write_en), .forwardsela_o(ex_forwardsela), .forwardselb_o(ex_forwardselb));
  alu                 alu       (.operand_a_i(ex_op_a), .operand_b_i(ex_op_b), .alu_op_i(ex_alu_op), .result_o(ex_alu_result));
  brc                 brc       (.operand_a_i(ex_forward_a_out), .operand_b_i(ex_forward_b_out), .zero_o(ex_zero), .less_signed_o(ex_less_signed), .less_unsigned_o(ex_less_unsigned));
  jump                jump      (.branch_signal_i(ex_br_signal), .zero_i(ex_zero), .less_signed_i(ex_less_signed), .less_unsigned_i(ex_less_unsigned), .jump_signal_o(ex_actual_branch));

  // EX/MEM Pipeline Register
  exmem_reg           exmem     (.mem_flushorhazard_o(mem_flushorhazard), .ex_flushorhazard_i(ex_flushorhazard), .mem_fix_o(mem_fix), .ex_fix_i(fix_signal), .mem_ctrl_o(mem_ctrl), .ex_ctrl_i(ex_update_en), .ex_valid_i(ex_valid), .mem_valid_o(mem_valid), .ex_wb_sel0_i(ex_wb_sel0), .ex_rd_write_en_i(ex_rd_write_en), .ex_memtoreg_i(ex_memtoreg), .ex_mem_read_en_i(ex_mem_read_en), .ex_mem_wr_en_i(ex_mem_wr_en), .ex_pc_i(ex_pc), .ex_result_i(ex_alu_final_result), .ex_rs2_data_i(ex_forward_b_out), .ex_rd_addr_write_i(ex_rd_addr_write), .ex_instruction_i(ex_instruction), .clk_i(clk_i), .rst_ni(rst_ni), .mem_wb_sel0_o(mem_wb_sel0), .mem_rd_write_en_o(mem_rd_write_en), .mem_memtoreg_o(mem_memtoreg), .mem_mem_read_en_o(mem_mem_read_en), .mem_mem_wr_en_o(mem_mem_wr_en), .mem_pc_o(mem_pc), .mem_result_o(mem_alu_result), .mem_rs2_data_o(mem_forward_b_data), .mem_rd_addr_write_o(mem_rd_addr_write), .mem_instruction_o(mem_instruction));

  // MEM Stage
  lsu                 lsu       (.i_clk(clk_i), .i_rstn(rst_ni), .i_addr(mem_alu_result), .i_wdata(mem_forward_b_data), .i_wren(mem_mem_wr_en), .i_funct3(mem_instruction[`FUNCT3]), .i_dmem_rdata(i_dmem_rdata), .o_dmem_addr(o_dmem_addr), .o_dmem_wdata(o_dmem_wdata), .o_dmem_bmsk(o_dmem_bmsk), .o_dmem_wren(o_dmem_wren), .o_ld_data(wb_data_rd));

  // MEM/WB Pipeline Register
  memwb_reg           memwb     (.mem_flushorhazard_i(mem_flushorhazard), .wb_flushorhazard_o(wb_flushorhazard), .mem_fix_i(mem_fix), .wb_fix_o(wb_fix), .mem_ctrl_i(mem_ctrl), .wb_ctrl_o(wb_ctrl), .mem_wb_sel0_i(mem_wb_sel0), .mem_rd_write_en_i(mem_rd_write_en), .mem_memtoreg_i(mem_memtoreg), .mem_valid_i(mem_valid), .mem_pc_i(mem_pc), .mem_result_i(mem_alu_result), .mem_rd_addr_write_i(mem_rd_addr_write), .clk_i(clk_i), .rst_ni(rst_ni), .wb_wb_sel0_o(wb_wb_sel0), .wb_rd_write_en_o(wb_rd_write_en), .wb_memtoreg_o(wb_memtoreg), .wb_valid_o(wb_valid), .wb_pc_o(wb_pc), .wb_result_o(wb_alu_result), .wb_rd_addr_write_o(wb_rd_addr_write));

  // WB Stage

//============================================================================================================//
// realend
endmodule