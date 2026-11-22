module memwb_reg #(
  parameter WIDTH      = 32,
  parameter REG_LENGTH = 5
)(
  // Control Signals
  input   wire                    mem_wb_sel0_i,
  input   wire                    mem_rd_write_en_i,
  input   wire                    mem_memtoreg_i,
  input   wire                    mem_valid_i,

  // Data Signals
  input   wire  [WIDTH-1:0]       mem_pc_i,
  input   wire  [WIDTH-1:0]       mem_data_rd_i,
  input   wire  [WIDTH-1:0]       mem_result_i,

  // Address Signals
  input   wire  [REG_LENGTH-1:0]  mem_rd_addr_write_i,

  // Clock and Reset
  input   wire                    clk_i,
  input   wire                    rst_ni,

  // Debug Signal Input
  input   wire                    mem_flushorhazard_i,
  input   wire                    mem_ctrl_i,
  input   wire                    mem_fix_i,

  // Control Signals Output
  output  logic                   wb_wb_sel0_o,
  output  logic                   wb_rd_write_en_o,
  output  logic                   wb_memtoreg_o,
  output  logic                   wb_valid_o,

  // Data Signals Output
  output  logic [WIDTH-1:0]       wb_pc_o,
  output  logic [WIDTH-1:0]       wb_data_rd_o,
  output  logic [WIDTH-1:0]       wb_result_o,

  // Address Signals Output
  output  logic [REG_LENGTH-1:0]  wb_rd_addr_write_o,

  // Debug Signal Output
  output logic                    wb_flushorhazard_o,
  output logic                    wb_ctrl_o,
  output logic                    wb_fix_o
);

//====================================DECLARATION==============================================================//

  reg                   reg_wb_sel0;
  reg                   reg_rd_write_en;
  reg                   reg_memtoreg;
  reg                   reg_valid;
  reg [WIDTH-1:0]       reg_pc;
  reg [WIDTH-1:0]       reg_data_rd;
  reg [WIDTH-1:0]       reg_result;
  reg [REG_LENGTH-1:0]  reg_rd_addr_write;
  reg                   reg_flushorhazard;
  reg                   reg_ctrl;
  reg                   reg_fix;

  assign wb_wb_sel0_o       = reg_wb_sel0;
  assign wb_rd_write_en_o   = reg_rd_write_en;
  assign wb_memtoreg_o      = reg_memtoreg;
  assign wb_valid_o         = reg_valid;
  assign wb_pc_o            = reg_pc;
  assign wb_data_rd_o       = reg_data_rd;
  assign wb_result_o        = reg_result;
  assign wb_rd_addr_write_o = reg_rd_addr_write;
  assign wb_flushorhazard_o = reg_flushorhazard;
  assign wb_ctrl_o          = reg_ctrl;
  assign wb_fix_o           = reg_fix;

//============================================================================================================//

//====================================COMBINATIONAL LOGIC=====================================================//



//============================================================================================================//

//=====================================SEQUENTIAL LOGIC=======================================================//

  always_ff @(posedge clk_i or negedge rst_ni) begin
    if (~rst_ni) begin
      reg_wb_sel0       <= '0;
      reg_rd_write_en   <= '0;
      reg_memtoreg      <= '0;
      reg_valid         <= '0;
      reg_flushorhazard <= '0;
      reg_pc            <= '0;
      reg_data_rd       <= '0;
      reg_result        <= '0;
      reg_rd_addr_write <= '0;
      reg_ctrl          <= '0;
      reg_fix           <= '0;
    end else begin
      reg_wb_sel0       <= mem_wb_sel0_i;
      reg_rd_write_en   <= mem_rd_write_en_i;
      reg_memtoreg      <= mem_memtoreg_i;
      reg_valid         <= mem_valid_i;
      reg_pc            <= mem_pc_i;
      reg_data_rd       <= mem_data_rd_i;
      reg_result        <= mem_result_i;
      reg_rd_addr_write <= mem_rd_addr_write_i;
      reg_flushorhazard <= mem_flushorhazard_i;
      reg_ctrl          <= mem_ctrl_i;
      reg_fix           <= mem_fix_i;
    end
  end

//============================================================================================================//

endmodule