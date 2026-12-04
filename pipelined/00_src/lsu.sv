module lsu #(
  parameter WIDTH = 32
)(
	input	wire             i_clk,
	input	wire             i_rstn,
  // từ datapath
  input  wire [WIDTH-1:0] i_addr,        // địa chỉ byte (alu_result)
  input  wire [WIDTH-1:0] i_wdata,       // rs2_data
  input  wire             i_wren,        // mem_wr_en từ controlunit
  input  wire [2:0]       i_funct3,      // instruction[14:12]
  // từ DMEM
  input  wire [WIDTH-1:0] i_dmem_rdata,
  // ra DMEM
  output wire [WIDTH-1:0] o_dmem_addr,
  output wire [WIDTH-1:0] o_dmem_wdata,
  output wire [3:0]       o_dmem_bmsk,
  output wire             o_dmem_wren,
  // ra regfile (qua memtoreg mux)
  output logic [WIDTH-1:0] o_ld_data
);

//====================================DECLARATION==============================================================//

  wire [1:0]   byte_offset;
  wire         is_byte;     // funct3[1:0] = 00  (LB, LBU, SB)
  wire         is_half;     // funct3[1:0] = 01  (LH, LHU, SH)
  wire         is_word;     // funct3[1:0] = 10  (LW, SW)

  wire [3:0]   mask_byte;
  wire [3:0]   mask_half;

  logic [7:0]  byte_sel;
  logic [15:0] half_sel;
  wire         sign_byte;
  wire         sign_half;

  wire [2:0] funct3_q;
  wire [1:0] byte_offset_q;
  wire       ld_is_byte;
  wire       ld_is_half;

//============================================================================================================//

//====================================COMBINATIONAL LOGIC=====================================================//

  assign byte_offset  = i_addr[1:0];

  assign is_byte      = ~i_funct3[1] & ~i_funct3[0];
  assign is_half      = ~i_funct3[1] &  i_funct3[0];
  assign is_word      =  i_funct3[1] & ~i_funct3[0];

  // ---------- Địa chỉ và write enable: đi thẳng, không lọc ----------
  assign o_dmem_addr  = i_addr;
  assign o_dmem_wren  = i_wren;

  // ---------- Store: byte mask ----------
  assign mask_byte    = {byte_offset[1] & byte_offset[0], byte_offset[1] & ~byte_offset[0], ~byte_offset[1] & byte_offset[0], ~byte_offset[1] & ~byte_offset[0]};
  assign mask_half    = {{2{byte_offset[1]}}, {2{~byte_offset[1]}}};   // không xử lý misaligned: chỉ dùng bit 1
  assign o_dmem_bmsk  = {4{i_wren}} & (({4{is_byte}} & mask_byte) | ({4{is_half}} & mask_half) | ({4{is_word}} & 4'b1111));

  // ---------- Store: căn dữ liệu bằng cách lặp, mask sẽ chọn đúng lane ----------
  assign o_dmem_wdata = ({WIDTH{is_byte}} & {4{i_wdata[7:0]}}) | ({WIDTH{is_half}} & {2{i_wdata[15:0]}}) | ({WIDTH{is_word}} & i_wdata);

  // ---------- Load: chọn byte / half ----------
  always_comb begin : byte_select
    case (byte_offset_q)
      2'b00:   byte_sel = i_dmem_rdata[ 7: 0];
      2'b01:   byte_sel = i_dmem_rdata[15: 8];
      2'b10:   byte_sel = i_dmem_rdata[23:16];
      default: byte_sel = i_dmem_rdata[31:24];
    endcase
  end

  always_comb begin : half_select
    half_sel = byte_offset_q[1] ? i_dmem_rdata[31:16] : i_dmem_rdata[15:0];
  end

  // funct3[2] = 1 là unsigned (LBU, LHU), = 0 là signed (LB, LH)
  assign ld_is_byte = ~funct3_q[1] & ~funct3_q[0];
  assign ld_is_half = ~funct3_q[1] &  funct3_q[0];

  assign sign_byte = ~funct3_q[2] & byte_sel[7];
  assign sign_half = ~funct3_q[2] & half_sel[15];

  always_comb begin : load_result
    if      (ld_is_byte) o_ld_data = {{24{sign_byte}}, byte_sel};
    else if (ld_is_half) o_ld_data = {{16{sign_half}}, half_sel};
    else              o_ld_data = i_dmem_rdata;                 // LW
  end

//============================================================================================================//


//==========================================MODULE============================================================//
		d_ffnbits #(.WIDTH(5)) ld_ctrl_ff (.i_d({i_funct3, i_addr[1:0]}), .i_clk(i_clk), .i_rst(~i_rstn), .i_en(1'b1), .o_q({funct3_q, byte_offset_q}));
//============================================================================================================//
endmodule