module idex_reg #(
  parameter WIDTH       = 32,
  parameter REG_LENGTH  = 5,
  parameter ALUOP_WIDTH = 4
)(
  // Control Signals
  input  wire                   id_wb_sel0_i,
  input  wire                   id_wb_sel1_i,
  input  wire                   id_rd_write_en_i,
  input  wire                   id_memtoreg_i,
  input  wire                   id_mem_read_en_i,
  input  wire                   id_mem_wr_en_i,
  input  wire [2:0]             id_branch_signal_i,
  input  wire [ALUOP_WIDTH-1:0] id_alu_op_i,
  input  wire                   id_op_a_sel_i,
  input  wire                   id_op_b_sel_i,
  input  wire                   id_predict_i,
  input  wire                   id_valid_i,

  // Data Signals
  input  wire [WIDTH-1:0]       id_pc_i,
  input  wire [WIDTH-1:0]       id_target_i,
  input  wire [WIDTH-1:0]       id_rs1_data_read_i,
  input  wire [WIDTH-1:0]       id_rs2_data_read_i,
  input  wire [WIDTH-1:0]       id_immout_i,

  // Address & Instruction Signals
  input  wire [REG_LENGTH-1:0]  id_rs1_addr_read_i,
  input  wire [REG_LENGTH-1:0]  id_rs2_addr_read_i,
  input  wire [REG_LENGTH-1:0]  id_rd_addr_write_i,
  input  wire [WIDTH-1:0]       id_instruction_i,

  // Clock, Reset and Fix Signal
  input  wire                   clk_i,
  input  wire                   rst_ni,
  input  wire                   fix_i,

  // Debug Signal Input
  input   wire                  id_flushorhazard_i,

  // Control Signals Output
  output logic                  ex_wb_sel0_o,
  output logic                  ex_wb_sel1_o,
  output logic                  ex_rd_write_en_o,
  output logic                  ex_memtoreg_o,
  output logic                  ex_mem_read_en_o,
  output logic                  ex_mem_wr_en_o,
  output logic [2:0]            ex_branch_signal_o,
  output logic [ALUOP_WIDTH-1:0] ex_alu_op_o,
  output logic                  ex_op_a_sel_o,
  output logic                  ex_op_b_sel_o,
  output logic                  ex_predict_o,
  output logic                  ex_valid_o,

  // Data Signals Output
  output logic [WIDTH-1:0]      ex_pc_o,
  output logic [WIDTH-1:0]      ex_target_o,
  output logic [WIDTH-1:0]      ex_rs1_data_read_o,
  output logic [WIDTH-1:0]      ex_rs2_data_read_o,
  output logic [WIDTH-1:0]      ex_immout_o,

  // Address & Instruction Signals Output
  output logic [REG_LENGTH-1:0] ex_rs1_addr_read_o,
  output logic [REG_LENGTH-1:0] ex_rs2_addr_read_o,
  output logic [REG_LENGTH-1:0] ex_rd_addr_write_o,
  output logic [WIDTH-1:0]      ex_instruction_o,

  // Debug Signal Output
  output logic                  ex_flushorhazard_o
);

//====================================DECLARATION==============================================================//

  reg                   reg_wb_sel0;
  reg                   reg_wb_sel1;
  reg                   reg_rd_write_en;
  reg                   reg_memtoreg;
  reg                   reg_mem_read_en;
  reg                   reg_mem_wr_en;
  reg [2:0]             reg_branch_signal;
  reg [ALUOP_WIDTH-1:0] reg_alu_op;
  reg                   reg_op_a_sel;
  reg                   reg_op_b_sel;
  reg                   reg_predict;
  reg                   reg_valid;
  reg [WIDTH-1:0]       reg_pc;
  reg [WIDTH-1:0]       reg_target;
  reg [WIDTH-1:0]       reg_rs1_data_read;
  reg [WIDTH-1:0]       reg_rs2_data_read;
  reg [WIDTH-1:0]       reg_immout;
  reg [REG_LENGTH-1:0]  reg_rs1_addr_read;
  reg [REG_LENGTH-1:0]  reg_rs2_addr_read;
  reg [REG_LENGTH-1:0]  reg_rd_addr_write;
  reg [WIDTH-1:0]       reg_instruction;
  reg                   reg_flushorhazard;

  assign ex_wb_sel0_o       = reg_wb_sel0;
  assign ex_wb_sel1_o       = reg_wb_sel1;
  assign ex_rd_write_en_o   = reg_rd_write_en;
  assign ex_memtoreg_o      = reg_memtoreg;
  assign ex_mem_read_en_o   = reg_mem_read_en;
  assign ex_mem_wr_en_o     = reg_mem_wr_en;
  assign ex_branch_signal_o = reg_branch_signal;
  assign ex_alu_op_o        = reg_alu_op;
  assign ex_op_a_sel_o      = reg_op_a_sel;
  assign ex_op_b_sel_o      = reg_op_b_sel;
  assign ex_predict_o       = reg_predict;
  assign ex_valid_o         = reg_valid;
  assign ex_pc_o            = reg_pc;
  assign ex_target_o        = reg_target;
  assign ex_rs1_data_read_o = reg_rs1_data_read;
  assign ex_rs2_data_read_o = reg_rs2_data_read;
  assign ex_immout_o        = reg_immout;
  assign ex_rs1_addr_read_o = reg_rs1_addr_read;
  assign ex_rs2_addr_read_o = reg_rs2_addr_read;
  assign ex_rd_addr_write_o = reg_rd_addr_write;
  assign ex_instruction_o   = reg_instruction;
  assign ex_flushorhazard_o = reg_flushorhazard;

//============================================================================================================//

//====================================COMBINATIONAL LOGIC=====================================================//



//============================================================================================================//

//=====================================SEQUENTIAL LOGIC=======================================================//

  always_ff @(posedge clk_i or negedge rst_ni) begin
    if (~rst_ni) begin
      reg_wb_sel0       <= '0;
      reg_wb_sel1       <= '0;
      reg_rd_write_en   <= '0;
      reg_memtoreg      <= '0;
      reg_mem_read_en   <= '0;
      reg_mem_wr_en     <= '0;
      reg_branch_signal <=  3'b111;
      reg_alu_op        <= '0;
      reg_op_a_sel      <= '0;
      reg_op_b_sel      <= '0;
      reg_predict       <= '0;
      reg_valid         <= '0;
      reg_pc            <= '0;
      reg_target        <= '0;
      reg_rs1_data_read <= '0;
      reg_rs2_data_read <= '0;
      reg_immout        <= '0;
      reg_rs1_addr_read <= '0;
      reg_rs2_addr_read <= '0;
      reg_rd_addr_write <= '0;
      reg_instruction   <= 32'h00000013; // ADDI x0, x0, 0 like nop
      reg_flushorhazard <= '0;
    end else if (fix_i) begin
      reg_wb_sel0       <= '0;
      reg_wb_sel1       <= '0;
      reg_rd_write_en   <= '0;
      reg_memtoreg      <= '0;
      reg_mem_read_en   <= '0;
      reg_mem_wr_en     <= '0;
      reg_branch_signal <=  3'b111;
      reg_alu_op        <= '0;
      reg_op_a_sel      <= '0;
      reg_op_b_sel      <= '0;
      reg_predict       <= '0;
      reg_valid         <= '0;
      reg_pc            <= '0;
      reg_target        <= '0;
      reg_rs1_data_read <= '0;
      reg_rs2_data_read <= '0;
      reg_immout        <= '0;
      reg_rs1_addr_read <= '0;
      reg_rs2_addr_read <= '0;
      reg_rd_addr_write <= '0;
      reg_instruction   <= 32'h00000013; // Ép thành NOP ngay lập tức khi có fix_i
      reg_flushorhazard <= '1;
    end else begin
      reg_wb_sel0       <= id_wb_sel0_i;
      reg_wb_sel1       <= id_wb_sel1_i;
      reg_rd_write_en   <= id_rd_write_en_i;
      reg_memtoreg      <= id_memtoreg_i;
      reg_mem_read_en   <= id_mem_read_en_i;
      reg_mem_wr_en     <= id_mem_wr_en_i;
      reg_branch_signal <= id_branch_signal_i;
      reg_alu_op        <= id_alu_op_i;
      reg_op_a_sel      <= id_op_a_sel_i;
      reg_op_b_sel      <= id_op_b_sel_i;
      reg_predict       <= id_predict_i;
      reg_valid         <= id_valid_i;
      reg_pc            <= id_pc_i;
      reg_target        <= id_target_i;
      reg_rs1_data_read <= id_rs1_data_read_i;
      reg_rs2_data_read <= id_rs2_data_read_i;
      reg_immout        <= id_immout_i;
      reg_rs1_addr_read <= id_rs1_addr_read_i;
      reg_rs2_addr_read <= id_rs2_addr_read_i;
      reg_rd_addr_write <= id_rd_addr_write_i;
      reg_instruction   <= id_instruction_i;
      reg_flushorhazard <= id_flushorhazard_i;
    end
  end

//============================================================================================================//

endmodule