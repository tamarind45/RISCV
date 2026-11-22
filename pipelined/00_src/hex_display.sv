module hex_display (
	input  logic        i_clk,
	input  logic        i_rstn,
	input  logic [11:0] i_addr,
	input  logic [31:0] i_wdata,
	input  logic [ 3:0] i_bmsk,
	input  logic        i_wren,
	output logic [31:0] o_rdata,
	output logic [ 6:0] o_hex0,
	output logic [ 6:0] o_hex1,
	output logic [ 6:0] o_hex2,
	output logic [ 6:0] o_hex3,
	output logic [ 6:0] o_hex4,
	output logic [ 6:0] o_hex5,
	output logic [ 6:0] o_hex6,
	output logic [ 6:0] o_hex7
);

//====================================DECLARATION==============================================================//
	logic [6:0] hex0_reg;
	logic [6:0] hex1_reg;
	logic [6:0] hex2_reg;
	logic [6:0] hex3_reg;
	logic [6:0] hex4_reg;
	logic [6:0] hex5_reg;
	logic [6:0] hex6_reg;
	logic [6:0] hex7_reg;

	wire [9:0] offset;
	wire       hex_range;
	
	wire       is_hex0, is_hex1, is_hex2, is_hex3;
	wire       is_hex4, is_hex5, is_hex6, is_hex7;
	
	wire       en_hex0, en_hex1, en_hex2, en_hex3;
	wire       en_hex4, en_hex5, en_hex6, en_hex7;
//============================================================================================================//

//====================================COMBINATIONAL LOGIC=====================================================//
	assign offset = i_addr[11:2];

	// Hex range nằm ở offset từ 0 đến 7 (7 bit cao của offset phải bằng 0)
	assign hex_range = ~|offset[9:3];

	// Giải mã địa chỉ bằng 3 bit cuối (không dùng toán tử so sánh ==)
	assign is_hex0 = hex_range & ~offset[2] & ~offset[1] & ~offset[0];
	assign is_hex1 = hex_range & ~offset[2] & ~offset[1] &  offset[0];
	assign is_hex2 = hex_range & ~offset[2] &  offset[1] & ~offset[0];
	assign is_hex3 = hex_range & ~offset[2] &  offset[1] &  offset[0];
	assign is_hex4 = hex_range &  offset[2] & ~offset[1] & ~offset[0];
	assign is_hex5 = hex_range &  offset[2] & ~offset[1] &  offset[0];
	assign is_hex6 = hex_range &  offset[2] &  offset[1] & ~offset[0];
	assign is_hex7 = hex_range &  offset[2] &  offset[1] &  offset[0];

	// Tín hiệu Enable ghi cho từng thanh ghi
	assign en_hex0 = i_wren & is_hex0;
	assign en_hex1 = i_wren & is_hex1;
	assign en_hex2 = i_wren & is_hex2;
	assign en_hex3 = i_wren & is_hex3;
	assign en_hex4 = i_wren & is_hex4;
	assign en_hex5 = i_wren & is_hex5;
	assign en_hex6 = i_wren & is_hex6;
	assign en_hex7 = i_wren & is_hex7;

	// XUẤT RA CHÂN (ACTIVE LOW)
	assign o_hex0 = ~hex0_reg;
	assign o_hex1 = ~hex1_reg;
	assign o_hex2 = ~hex2_reg;
	assign o_hex3 = ~hex3_reg;
	assign o_hex4 = ~hex4_reg;
	assign o_hex5 = ~hex5_reg;
	assign o_hex6 = ~hex6_reg;
	assign o_hex7 = ~hex7_reg;

	// ĐỌC LẠI THANH GHI: Trả về giá trị chưa đảo, chèn 25 bit 0 ở cao
	assign o_rdata = ({25'b0, hex0_reg} & {32{is_hex0}}) |
	                 ({25'b0, hex1_reg} & {32{is_hex1}}) |
	                 ({25'b0, hex2_reg} & {32{is_hex2}}) |
	                 ({25'b0, hex3_reg} & {32{is_hex3}}) |
	                 ({25'b0, hex4_reg} & {32{is_hex4}}) |
	                 ({25'b0, hex5_reg} & {32{is_hex5}}) |
	                 ({25'b0, hex6_reg} & {32{is_hex6}}) |
	                 ({25'b0, hex7_reg} & {32{is_hex7}});
//============================================================================================================//

//=====================================SEQUENTIAL LOGIC=======================================================//
	always_ff @(posedge i_clk or negedge i_rstn) begin
		if (!i_rstn) begin
			hex0_reg <= 7'b0;
			hex1_reg <= 7'b0;
			hex2_reg <= 7'b0;
			hex3_reg <= 7'b0;
			hex4_reg <= 7'b0;
			hex5_reg <= 7'b0;
			hex6_reg <= 7'b0;
			hex7_reg <= 7'b0;
		end else begin
			if (en_hex0) begin if (i_bmsk[0]) hex0_reg <= i_wdata[6:0]; end
			if (en_hex1) begin if (i_bmsk[0]) hex1_reg <= i_wdata[6:0]; end
			if (en_hex2) begin if (i_bmsk[0]) hex2_reg <= i_wdata[6:0]; end
			if (en_hex3) begin if (i_bmsk[0]) hex3_reg <= i_wdata[6:0]; end
			if (en_hex4) begin if (i_bmsk[0]) hex4_reg <= i_wdata[6:0]; end
			if (en_hex5) begin if (i_bmsk[0]) hex5_reg <= i_wdata[6:0]; end
			if (en_hex6) begin if (i_bmsk[0]) hex6_reg <= i_wdata[6:0]; end
			if (en_hex7) begin if (i_bmsk[0]) hex7_reg <= i_wdata[6:0]; end
		end
	end
//============================================================================================================//

endmodule