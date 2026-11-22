`include "packedparam.sv"

module singlecycle #(
  parameter WIDTH = 32
)(
  // Global
  input  wire              i_clk,
  input  wire              i_rstn,
  // Instruction fetch
  output wire [WIDTH-1:0]  o_imem_addr,
  input  wire [WIDTH-1:0]  i_imem_rdata,
  // Data memory
  output wire [WIDTH-1:0]  o_dmem_addr,
  output wire [WIDTH-1:0]  o_dmem_wdata,
  output wire [3:0]        o_dmem_bmsk,
  output wire              o_dmem_wren,
  input  wire [WIDTH-1:0]  i_dmem_rdata,
  // Debug
  output wire              o_db_valid
);

//====================================DECLARATION==============================================================//

  wire [WIDTH-1:0] pc;
  wire [WIDTH-1:0] pc_next;
  wire [WIDTH-1:0] pc_four;
  wire [WIDTH-1:0] instruction;
  wire             sign_signal;
  wire             wb_sel0;
  wire             wb_sel1;
  wire             mem_wr_en;
  wire             memtoreg;
  wire [2:0]       branch_signal;
  wire [3:0]       alu_op;
  wire             op_a_sel;
  wire             op_b_sel;
  wire             rd_write_en;
  wire             valid;
  wire [WIDTH-1:0] rd1_data;
  wire [WIDTH-1:0] rd_data;
  wire [WIDTH-1:0] re_data;
  wire [WIDTH-1:0] rs1_data;
  wire [WIDTH-1:0] rs2_data;
  wire [WIDTH-1:0] imm;
  wire [WIDTH-1:0] op_a;
  wire [WIDTH-1:0] op_b;
  wire [WIDTH-1:0] alu_result;
  wire [WIDTH-1:0] mem;
  wire             zero_flag;
  wire             less_signed_flag;
  wire             less_unsigned_flag;
  wire             jump_signal;

  assign o_imem_addr = pc;
  assign instruction = i_imem_rdata;
  assign op_a        = op_a_sel  ? pc       : rs1_data;
  assign op_b        = op_b_sel  ? imm      : rs2_data;
  assign re_data     = memtoreg  ? mem      : alu_result;
  assign rd1_data    = wb_sel1   ? imm      : re_data;
  assign rd_data     = wb_sel0   ? pc_four  : rd1_data;
  assign pc_next     = jump_signal ? {alu_result[31:1], 1'b0} : pc_four;   // JALR: xoá bit 0 của địa chỉ đích
  assign o_db_valid  = valid & i_rstn;

//============================================================================================================//

//==========================================MODULE============================================================//

  programcounter      pc_u    (.rst_ni(i_rstn), .clk_i(i_clk), .pc_next_i(pc_next), .pc_o(pc));
  controlunit         cu      (.instruction_i(instruction), .sign_signal_o(sign_signal), .wb_sel0_o(wb_sel0), .wb_sel1_o(wb_sel1), .mem_wr_en_o(mem_wr_en), .memtoreg_o(memtoreg), .alu_op_o(alu_op), .op_a_sel_o(op_a_sel), .op_b_sel_o(op_b_sel), .rd_write_en_o(rd_write_en), .br_signal_o(branch_signal), .o_valid(valid));
  regfile             regfile (.rs1_addr_read_i(instruction[`RS1]), .rs2_addr_read_i(instruction[`RS2]), .rd_addr_write_i(instruction[`RD]), .rd_write_en_i(rd_write_en), .rd_data_write_i(rd_data), .clk_i(i_clk), .rst_ni(i_rstn), .rs1_data_read_o(rs1_data), .rs2_data_read_o(rs2_data));
  immgen              immgen  (.instruction_i(instruction), .sign_signal_i(sign_signal), .immout_o(imm));
  alu                 alu     (.operand_a_i(op_a), .operand_b_i(op_b), .alu_op_i(alu_op), .result_o(alu_result));
  lsu                 lsu     (.i_addr(alu_result), .i_wdata(rs2_data), .i_wren(mem_wr_en), .i_funct3(instruction[`FUNCT3]), .i_dmem_rdata(i_dmem_rdata), .o_dmem_addr(o_dmem_addr), .o_dmem_wdata(o_dmem_wdata), .o_dmem_bmsk(o_dmem_bmsk), .o_dmem_wren(o_dmem_wren), .o_ld_data(mem));
  brc                 brc     (.operand_a_i(rs1_data), .operand_b_i(rs2_data), .zero_o(zero_flag), .less_signed_o(less_signed_flag), .less_unsigned_o(less_unsigned_flag));
  jump                jump    (.branch_signal_i(branch_signal), .zero_i(zero_flag), .less_signed_i(less_signed_flag), .less_unsigned_i(less_unsigned_flag), .jump_signal_o(jump_signal));
  add_subtract_32bits add     (.x_i(pc), .y_i(32'd4), .cin_i(1'b0), .s_o(pc_four), .cout_o(), .final_cin_o());

//============================================================================================================//

endmodule