module exmem_reg #(
  parameter WIDTH      = 32,
  parameter REG_LENGTH = 5
)(
  // Control Signals
  input   wire                    ex_wb_sel0_i,
  input   wire                    ex_rd_write_en_i,
  input   wire                    ex_memtoreg_i,
  input   wire                    ex_mem_read_en_i,
  input   wire                    ex_mem_wr_en_i,
  input   wire                    ex_valid_i,

  // Data Signals
  input   wire  [WIDTH-1:0]       ex_pc_i,
  input   wire  [WIDTH-1:0]       ex_result_i,
  input   wire  [WIDTH-1:0]       ex_rs2_data_i,

  // Address & Instruction Signals
  input   wire  [REG_LENGTH-1:0]  ex_rd_addr_write_i,
  input   wire  [WIDTH-1:0]       ex_instruction_i,

  // Clock and Reset
  input   wire                    clk_i,
  input   wire                    rst_ni,

  // Debug Signal Input
  input   wire                    ex_flushorhazard_i,
  input   wire                    ex_ctrl_i,
  input   wire                    ex_fix_i,

  // Control Signals Output
  output  logic                   mem_wb_sel0_o,
  output  logic                   mem_rd_write_en_o,
  output  logic                   mem_memtoreg_o,
  output  logic                   mem_mem_read_en_o,
  output  logic                   mem_mem_wr_en_o,
  output  logic                   mem_valid_o,

  // Data Signals Output
  output  logic [WIDTH-1:0]       mem_pc_o,
  output  logic [WIDTH-1:0]       mem_result_o,
  output  logic [WIDTH-1:0]       mem_rs2_data_o,

  // Address & Instruction Signals Output
  output  logic [REG_LENGTH-1:0]  mem_rd_addr_write_o,
  output  logic [WIDTH-1:0]       mem_instruction_o,

  // Debug Signal Output
  output logic                    mem_flushorhazard_o,
  output logic                    mem_ctrl_o,
  output logic                    mem_fix_o
);

//====================================DECLARATION==============================================================//

  reg                   reg_wb_sel0;
  reg                   reg_rd_write_en;
  reg                   reg_memtoreg;
  reg                   reg_mem_read_en;
  reg                   reg_mem_wr_en;
  reg                   reg_valid;
  reg [WIDTH-1:0]       reg_pc;
  reg [WIDTH-1:0]       reg_result;
  reg [WIDTH-1:0]       reg_rs2_data;
  reg [REG_LENGTH-1:0]  reg_rd_addr_write;
  reg [WIDTH-1:0]       reg_instruction;
  reg                   reg_flushorhazard;
  reg                   reg_ctrl;
  reg                   reg_fix;

  assign mem_wb_sel0_o       = reg_wb_sel0;
  assign mem_rd_write_en_o   = reg_rd_write_en;
  assign mem_memtoreg_o      = reg_memtoreg;
  assign mem_mem_read_en_o   = reg_mem_read_en;
  assign mem_mem_wr_en_o     = reg_mem_wr_en;
  assign mem_valid_o         = reg_valid;
  assign mem_pc_o            = reg_pc;
  assign mem_result_o        = reg_result;
  assign mem_rs2_data_o      = reg_rs2_data;
  assign mem_rd_addr_write_o = reg_rd_addr_write;
  assign mem_instruction_o   = reg_instruction;
  assign mem_flushorhazard_o = reg_flushorhazard;
  assign mem_ctrl_o          = reg_ctrl;
  assign mem_fix_o           = reg_fix;

//============================================================================================================//

//====================================COMBINATIONAL LOGIC=====================================================//



//============================================================================================================//

//=====================================SEQUENTIAL LOGIC=======================================================//

  always_ff @(posedge clk_i or negedge rst_ni) begin
    if (~rst_ni) begin
      reg_wb_sel0       <= '0;
      reg_rd_write_en   <= '0;
      reg_memtoreg      <= '0;
      reg_mem_read_en   <= '0;
      reg_mem_wr_en     <= '0;
      reg_valid         <= '0;
      reg_pc            <= '0;
      reg_result        <= '0;
      reg_rs2_data      <= '0;
      reg_rd_addr_write <= '0;
      reg_instruction   <= '0;
      reg_flushorhazard <= '0;
      reg_ctrl          <= '0;
      reg_fix           <= '0;
    end else begin
      reg_wb_sel0       <= ex_wb_sel0_i;
      reg_rd_write_en   <= ex_rd_write_en_i;
      reg_memtoreg      <= ex_memtoreg_i;
      reg_mem_read_en   <= ex_mem_read_en_i;
      reg_mem_wr_en     <= ex_mem_wr_en_i;
      reg_valid         <= ex_valid_i;
      reg_pc            <= ex_pc_i;
      reg_result        <= ex_result_i;
      reg_rs2_data      <= ex_rs2_data_i;
      reg_rd_addr_write <= ex_rd_addr_write_i;
      reg_instruction   <= ex_instruction_i;
      reg_flushorhazard <= ex_flushorhazard_i;
      reg_ctrl          <= ex_ctrl_i;
      reg_fix           <= ex_fix_i;
    end
  end

//============================================================================================================//

endmodule