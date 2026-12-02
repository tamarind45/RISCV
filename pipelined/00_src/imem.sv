module imem #(
  parameter logic [31:0] START_ADDR  = 32'h8000_0000,
  parameter int unsigned ADDR_WIDTH  = 19,
  parameter string       PROGRAMFILE = "program.hex"
)(
  input  logic        i_clk,
  input  logic [31:0] i_addr,
  input  logic        i_en,
  output logic [31:0] o_data
);

//*******************Declaration*******************//

  logic [31:0] memory [0:(1 << (ADDR_WIDTH - 2))-1];   // mỗi phần tử là 1 lệnh 32-bit (1 word)

  wire         borrow;                                 // 1 khi i_addr < START_ADDR
  wire  [31:0] offset_addr;                            // i_addr - START_ADDR
  wire         is_mem;

  assign is_mem = ~borrow & ~|offset_addr[31:ADDR_WIDTH];

//*************************************************//

//*******************Initial*******************//

  initial begin
    if (PROGRAMFILE != "") $readmemh(PROGRAMFILE, memory);
  end

//*********************************************//

//*******************Sequential Logic*******************//

  always_ff @(posedge i_clk) begin : outputsignal
    if (i_en) begin
      if (is_mem) o_data <= memory[offset_addr[ADDR_WIDTH-1:2]];
      else        o_data <= '0;
    end
  end

//******************************************************//

//*******************Module*******************//

  add_subtract_32bits sub (.x_i(i_addr), .y_i(START_ADDR), .cin_i(1'b1), .s_o(offset_addr), .cout_o(borrow), .final_cin_o());

//********************************************//

endmodule
