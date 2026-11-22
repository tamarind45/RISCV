module controlunit #(
  parameter WIDTH = 32,
  parameter ALUOP = 4
)(
  input   wire  [WIDTH-1:0]   instruction_i,
  output  reg                 sign_signal_o,  // signed or unsigned for immgen (0 signed and 1 unsigned)
  output  reg                 wb_sel0_o,      // 1 for PC + 4 and 0 for (imm<<12 or memregdata)
  output  reg                 wb_sel1_o,      // 1 for imm<<12 and 0 for memregdata)
  output  reg                 mem_wr_en_o,    // 1 for enable
  output  reg                 memtoreg_o,     // 1 for mem and 0 for reg
  output  reg   [ALUOP-1:0]   alu_op_o,
  output  reg                 op_a_sel_o,     // 0-reg, 1-PC
  output  reg                 op_b_sel_o,     // 0-reg, 1-imm
  output  reg                 rd_write_en_o,
  output  reg   [2:0]         br_signal_o,    // ready to jump, '1 = dont jump
  output  reg                 mem_read_en_o,  // 1 = load instruction
  output  reg                 o_valid         // 1 = legal RV32I instruction, 0 = illegal
);

//*******************Declaration*******************//

  wire [6:0] opcode;
  wire [2:0] funct3;
  wire [6:0] funct7;

  assign opcode = instruction_i[6:0];
  assign funct3 = instruction_i[14:12];
  assign funct7 = instruction_i[31:25];

//*************************************************//

//*******************Case*******************//
always_comb begin : outputsignal
  o_valid = 1'b0;                     // default: illegal
  mem_read_en_o = 1'b0;               // default: not a load
  case (opcode)
    7'b0110011 : begin // Operation
      case (funct7)
        7'b0000000 : begin
          rd_write_en_o = 1'b1;       // including rd
          wb_sel0_o     = 1'b0;       // reg
          wb_sel1_o     = 1'b0;       // reg
          mem_wr_en_o   = 1'b0;       // dont write to mem
          memtoreg_o    = 1'b0;       // reg
          op_a_sel_o    = 1'b0;       // reg
          op_b_sel_o    = 1'b0;       // reg
          sign_signal_o = 1'b0;       // dont care
          br_signal_o   = '1;         // dont jump
          o_valid       = 1'b1;       // ADD, SLL, SLT, SLTU, XOR, SRL, OR, AND
          case (funct3)
            3'b000 : begin
              alu_op_o = 4'b0000;     // ADD -> ADD
            end
            3'b001 : begin
              alu_op_o = 4'b0101;     // SLL -> SLL
            end
            3'b010 : begin
              alu_op_o = 4'b1000;     // SLT -> SLT
            end
            3'b011 : begin
              alu_op_o = 4'b1001;     // SLTU -> SLTU
            end
            3'b100 : begin
              alu_op_o = 4'b0100;     // XOR -> XOR
            end
            3'b101 : begin
              alu_op_o = 4'b0110;     // SRL -> SRL
            end
            3'b110 : begin
              alu_op_o = 4'b0011;     // OR -> OR
            end
            3'b111 : begin
              alu_op_o = 4'b0010;     // AND -> AND
            end
            default : begin
              alu_op_o = '0;
            end
          endcase
        end

        7'b0100000 : begin
          rd_write_en_o = 1'b1;       // including rd
          wb_sel0_o     = 1'b0;       // reg
          wb_sel1_o     = 1'b0;       // reg
          mem_wr_en_o   = 1'b0;       // dont write to mem
          memtoreg_o    = 1'b0;       // reg
          op_a_sel_o    = 1'b0;       // reg
          op_b_sel_o    = 1'b0;       // reg
          sign_signal_o = 1'b0;       // dont care
          br_signal_o   = '1;         // dont jump
          case (funct3)
            3'b000 : begin
              alu_op_o = 4'b0001;     // SUB -> SUB
              o_valid  = 1'b1;
            end
            3'b101 : begin
              alu_op_o = 4'b0111;     // SRA -> SRA
              o_valid  = 1'b1;
            end
            default : begin
              alu_op_o      = '0;
              rd_write_en_o = 1'b0;
              o_valid       = 1'b0;
            end
          endcase
        end
        default : begin
          rd_write_en_o = 1'b0;
          wb_sel0_o     = 1'b0;
          wb_sel1_o     = 1'b0;
          mem_wr_en_o   = 1'b0;
          memtoreg_o    = 1'b0;
          op_a_sel_o    = 1'b0;
          op_b_sel_o    = 1'b0;
          alu_op_o      = '0;
          sign_signal_o = 1'b0;
          br_signal_o   = '1;         // dont jump
          o_valid       = 1'b0;
        end
      endcase
    end

    7'b0010011 : begin // Immediate Operation
      rd_write_en_o = 1'b1;           // including rd
      wb_sel0_o     = 1'b0;           // reg
      wb_sel1_o     = 1'b0;           // reg
      mem_wr_en_o   = 1'b0;           // dont write to mem
      memtoreg_o    = 1'b0;           // reg
      op_a_sel_o    = 1'b0;           // reg
      op_b_sel_o    = 1'b1;           // imm
      br_signal_o   = '1;             // dont jump
      o_valid       = 1'b1;
      case (funct3)
        3'b000 : begin
          alu_op_o      = 4'b0000;    // ADDI -> ADD
          sign_signal_o = 1'b0;       // signed immediate
        end
        3'b001 : begin
          sign_signal_o = 1'b0;       // don't care
          case (funct7)
            7'b0000000 : begin
              alu_op_o      = 4'b0101;  // SLLI -> SLL
            end
            default : begin
              alu_op_o      = '0;
              rd_write_en_o = 1'b0;     // illegal SLLI
              o_valid       = 1'b0;
            end
          endcase
        end
        3'b010 : begin
          alu_op_o      = 4'b1000;    // SLTI -> SLT
          sign_signal_o = 1'b0;       // signed immediate
        end
        3'b011 : begin
          alu_op_o      = 4'b1001;    // SLTIU -> SLTU
          sign_signal_o = 1'b0;       // signed immediate
        end
        3'b100 : begin
          alu_op_o      = 4'b0100;    // XORI -> XOR
          sign_signal_o = 1'b0;       // signed immediate
        end
        3'b101 : begin
          case (funct7)
            7'b0000000 : begin
              alu_op_o      = 4'b0110;    // SRLI -> SRL
              sign_signal_o = 1'b0;       // don't care
            end
            7'b0100000 : begin
              alu_op_o      = 4'b0111;    // SRAI -> SRA
              sign_signal_o = 1'b0;       // don't care
            end
            default : begin
              alu_op_o      = '0;
              sign_signal_o = '0;
              rd_write_en_o = 1'b0;
              o_valid       = 1'b0;
            end
          endcase
        end
        3'b110 : begin
          alu_op_o      = 4'b0011;    // ORI -> OR
          sign_signal_o = 1'b0;       // signed immediate
        end
        3'b111 : begin
          alu_op_o      = 4'b0010;    // ANDI -> AND
          sign_signal_o = 1'b0;       // signed immediate
        end
        default : begin
          alu_op_o      = '0;
          sign_signal_o = '0;
          rd_write_en_o = 1'b0;
          o_valid       = 1'b0;
        end
      endcase
    end

    7'b1100011 : begin // B-type, branch
      rd_write_en_o = 1'b0;           // dont write to rd
      wb_sel0_o     = 1'b0;           // dont care
      wb_sel1_o     = 1'b0;           // dont care
      mem_wr_en_o   = 1'b0;           // dont write to mem
      memtoreg_o    = 1'b0;           // reg
      op_a_sel_o    = 1'b1;           // PC
      op_b_sel_o    = 1'b1;           // imm
      alu_op_o      = '0;             // ADD
      sign_signal_o = 1'b0;           // signed
      o_valid       = 1'b1;
      case (funct3)
        3'b000 : br_signal_o = 3'b000;   // zero
        3'b001 : br_signal_o = 3'b001;   // not zero
        3'b100 : br_signal_o = 3'b010;   // less signed
        3'b101 : br_signal_o = 3'b011;   // not less signed
        3'b110 : br_signal_o = 3'b100;   // less unsigned
        3'b111 : br_signal_o = 3'b101;   // not less unsigned
        default: begin
          br_signal_o = '1;              // not jump
          o_valid     = 1'b0;            // funct3 = 010, 011 are illegal
        end
      endcase
    end

    7'b0110111 : begin // U-type, lui
      rd_write_en_o = 1'b1;           // write to rd
      wb_sel0_o     = 1'b0;
      wb_sel1_o     = 1'b1;           // imm<<12
      mem_wr_en_o   = 1'b0;           // dont write to mem
      memtoreg_o    = 1'b0;           // dont care
      op_a_sel_o    = 1'b0;           // dont care
      op_b_sel_o    = 1'b0;           // dont care
      alu_op_o      = '0;             // dont care
      sign_signal_o = 1'b0;           // signed
      br_signal_o   = '1;             // dont jump
      o_valid       = 1'b1;
    end

    7'b0010111 : begin // U-type, auipc
      rd_write_en_o = 1'b1;           // write to rd
      wb_sel0_o     = 1'b0;
      wb_sel1_o     = 1'b0;           // alu result
      mem_wr_en_o   = 1'b0;           // dont write to mem
      memtoreg_o    = 1'b0;           // alu result
      op_a_sel_o    = 1'b1;           // PC
      op_b_sel_o    = 1'b1;           // imm, here is imm<<12
      alu_op_o      = '0;             // ADD
      sign_signal_o = 1'b0;           // signed
      br_signal_o   = '1;             // dont jump
      o_valid       = 1'b1;
    end

    7'b1101111 : begin // J-type, jal
      rd_write_en_o = 1'b1;           // write to rd
      wb_sel0_o     = 1'b1;           // PC + 4
      wb_sel1_o     = 1'b0;           // dont care
      mem_wr_en_o   = 1'b0;           // dont write to mem
      memtoreg_o    = 1'b0;           // alu result
      op_a_sel_o    = 1'b1;           // PC
      op_b_sel_o    = 1'b1;           // imm
      alu_op_o      = '0;             // ADD
      sign_signal_o = 1'b0;           // signed
      br_signal_o   = 3'b110;         // jump
      o_valid       = 1'b1;
    end

    7'b1100111 : begin // J-type, jalr
      wb_sel0_o     = 1'b1;           // PC + 4
      wb_sel1_o     = 1'b0;           // dont care
      mem_wr_en_o   = 1'b0;           // dont write to mem
      memtoreg_o    = 1'b0;           // alu result
      op_a_sel_o    = 1'b0;           // reg, rs1
      op_b_sel_o    = 1'b1;           // imm
      alu_op_o      = '0;             // ADD
      sign_signal_o = 1'b0;           // signed
      case (funct3)
        3'b000 : begin
          rd_write_en_o = 1'b1;       // write to rd
          br_signal_o   = 3'b110;     // jump
          o_valid       = 1'b1;
        end
        default : begin
          rd_write_en_o = 1'b0;       // illegal JALR
          br_signal_o   = '1;         // dont jump
          o_valid       = 1'b0;
        end
      endcase
    end

    7'b0000011 : begin // I type, load
      wb_sel0_o     = 1'b0;           // mem
      wb_sel1_o     = 1'b0;           // mem
      mem_wr_en_o   = 1'b0;           // dont write to mem
      memtoreg_o    = 1'b1;           // mem instead of reg
      op_a_sel_o    = 1'b0;           // reg, rs1
      op_b_sel_o    = 1'b1;           // imm
      alu_op_o      = '0;             // ADD
      sign_signal_o = 1'b0;           // signed
      br_signal_o   = '1;             // dont jump
      case (funct3)
        3'b000, 3'b001, 3'b010, 3'b100, 3'b101 : begin   // LB, LH, LW, LBU, LHU
          rd_write_en_o = 1'b1;       // write to rd
          mem_read_en_o = 1'b1;       // load
          o_valid       = 1'b1;
        end
        default : begin
          rd_write_en_o = 1'b0;       // illegal load
          o_valid       = 1'b0;
        end
      endcase
    end

    7'b0100011 : begin // S type, store
      rd_write_en_o = 1'b0;           // dont write to rd
      wb_sel0_o     = 1'b0;           // dont care
      wb_sel1_o     = 1'b0;           // dont care
      memtoreg_o    = 1'b0;           // dont care
      op_a_sel_o    = 1'b0;           // reg, rs1
      op_b_sel_o    = 1'b1;           // imm
      alu_op_o      = '0;             // ADD
      sign_signal_o = 1'b0;           // signed
      br_signal_o   = '1;             // dont jump
      case (funct3)
        3'b000, 3'b001, 3'b010 : begin   // SB, SH, SW
          mem_wr_en_o = 1'b1;         // write to mem
          o_valid     = 1'b1;
        end
        default : begin
          mem_wr_en_o = 1'b0;         // illegal store
          o_valid     = 1'b0;
        end
      endcase
    end

    default : begin
      rd_write_en_o = 1'b0;
      wb_sel0_o     = 1'b0;
      wb_sel1_o     = 1'b0;
      mem_wr_en_o   = 1'b0;
      memtoreg_o    = 1'b0;
      op_a_sel_o    = 1'b0;
      op_b_sel_o    = 1'b0;
      alu_op_o      = '0;
      sign_signal_o = 1'b0;
      br_signal_o   = '1;             // dont jump
      o_valid       = 1'b0;
    end
  endcase
end
//******************************************//

endmodule