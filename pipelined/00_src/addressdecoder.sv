module addressdecoder (
	input  logic [31:0] i_addr,
	output logic [ 7:0] o_fieldsel,
	output logic [31:0] o_addr
);

// IMEM: 0x8000_0000 - 0x83FF_FFFF
// DMEM: 0x8400_0000 - 0x8400_3FFF
// LED: 0x4000_0000 - 0x4000_0FFF
// HEX: 0x4000_1000 - 0x4000_1FFF
// SW: 0x4000_2000 - 0x4000_2FFF
// KEY: 0x4000_3000 - 0x4000_3FFF
// Timer: 0x4000_4000 - 0x4000_4FFF
// GPIO: 0x4000_5000 - 0x4000_5FFF
// Reserved: 0x4000_6000 - 0x4000_EFFF
// TB Device: 0x4000_F000 - 0x4000_FFFF

//====================================DECLARATION==============================================================//
	wire is_io_base;
	
	wire is_dmem;
	wire is_led;
	wire is_hex;
	wire is_sw;
	wire is_key;
	wire is_timer;
	wire is_gpio;
	wire is_tb;
//============================================================================================================//

//====================================COMBINATIONAL LOGIC=====================================================//
	assign is_io_base = ~i_addr[31] & i_addr[30] & ~|i_addr[29:16];  // io = 0x4000        

	assign is_dmem = i_addr[31] & ~|i_addr[30:27] & i_addr[26] & ~|i_addr[25:14];

	assign is_led   = is_io_base & ~|i_addr[15:12];
	assign is_hex   = is_io_base & ~|i_addr[15:13] &  i_addr[12];
	assign is_sw    = is_io_base & ~i_addr[15] & ~i_addr[14] &  i_addr[13] & ~i_addr[12];
	assign is_key   = is_io_base & ~i_addr[15] & ~i_addr[14] &  i_addr[13] &  i_addr[12];
	assign is_timer = is_io_base & ~i_addr[15] &  i_addr[14] & ~i_addr[13] & ~i_addr[12];
	assign is_gpio  = is_io_base & ~i_addr[15] &  i_addr[14] & ~i_addr[13] &  i_addr[12];
	assign is_tb    = is_io_base &  &i_addr[15:12];

	assign o_fieldsel = {is_tb, is_gpio, is_timer, is_key, is_sw, is_hex, is_led, is_dmem};
	
	assign o_addr     = i_addr;
//============================================================================================================//

endmodule