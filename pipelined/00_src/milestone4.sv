`ifndef IMEM_ADDR_WIDTH
	`define IMEM_ADDR_WIDTH 26
`endif
`ifndef DMEM_ADDR_WIDTH
	`define DMEM_ADDR_WIDTH 14
`endif

module milestone4 (
	input  logic        i_clk,
	input  logic        i_rstn,
	input  logic [17:0] i_sw,
	input  logic [ 3:0] i_key,
	input  logic [31:0] i_gpio_in,
	output logic [31:0] o_ledr,
	output logic [31:0] o_ledg,
	output logic [31:0] o_ledb,
	output logic [ 6:0] o_hex0,
	output logic [ 6:0] o_hex1,
	output logic [ 6:0] o_hex2,
	output logic [ 6:0] o_hex3,
	output logic [ 6:0] o_hex4,
	output logic [ 6:0] o_hex5,
	output logic [ 6:0] o_hex6,
	output logic [ 6:0] o_hex7,
	output logic [31:0] o_gpio_out,
	output logic [31:0] o_gpio_dir,
	output logic        o_event_valid,
	output logic [31:0] o_event_data,
	output logic        o_print_valid,
	output logic [ 7:0] o_print_char,
	output logic        o_halt,
	output logic        o_db_valid,
	output logic        o_db_branch,
	output logic        o_db_mispred
);

//====================================DECLARATION==============================================================//
	wire [31:0] imem_addr;
	wire        imem_en;
	wire [31:0] imem_rdata;

	wire [31:0] core_addr;
	wire [31:0] core_wdata;
	wire [ 3:0] core_bmsk;
	wire        core_wren;
	wire [31:0] core_rdata;

	wire [31:0] bus_addr;
	wire [31:0] bus_wdata;
	wire [ 3:0] bus_bmsk;

	wire        wren_dmem;
	wire        wren_led;
	wire        wren_hex;
	wire        wren_sw;
	wire        wren_key;
	wire        wren_timer;
	wire        wren_gpio;
	wire        wren_tb;

	wire [31:0] rdata_dmem;
	wire [31:0] rdata_led;
	wire [31:0] rdata_hex;
	wire [31:0] rdata_sw;
	wire [31:0] rdata_key;
	wire [31:0] rdata_timer;
	wire [31:0] rdata_gpio;

	wire 	  		dmem_rden;
//============================================================================================================//

//==========================================MODULE============================================================//
	pipelined core (.i_clk(i_clk), .i_rstn(i_rstn), .o_imem_addr(imem_addr), .o_dmem_rden(dmem_rden), .o_imem_en(imem_en), .i_imem_rdata(imem_rdata), .o_dmem_addr(core_addr), .o_dmem_wdata(core_wdata), .o_dmem_bmsk(core_bmsk), .o_dmem_wren(core_wren), .i_dmem_rdata(core_rdata), .o_db_valid(o_db_valid), .o_db_branch(o_db_branch), .o_db_mispred(o_db_mispred));

	imem #(.START_ADDR(32'h8000_0000), .ADDR_WIDTH(`IMEM_ADDR_WIDTH)) instr_mem (.i_clk(i_clk), .i_addr(imem_addr), .i_en(imem_en), .o_data(imem_rdata));

	simple_bus bus (.i_clk(i_clk), .i_rstn(i_rstn), .i_rden(dmem_rden), .i_addr(core_addr), .i_wdata(core_wdata), .i_bmsk(core_bmsk), .i_wren(core_wren), .o_rdata(core_rdata), .i_rdata_dmem(rdata_dmem), .i_rdata_led(rdata_led), .i_rdata_hex(rdata_hex), .i_rdata_sw(rdata_sw), .i_rdata_key(rdata_key), .i_rdata_timer(rdata_timer), .i_rdata_gpio(rdata_gpio), .o_addr(bus_addr), .o_wdata(bus_wdata), .o_bmsk(bus_bmsk), .o_wren_dmem(wren_dmem), .o_wren_led(wren_led), .o_wren_hex(wren_hex), .o_wren_sw(wren_sw), .o_wren_key(wren_key), .o_wren_timer(wren_timer), .o_wren_gpio(wren_gpio), .o_wren_tb(wren_tb));

	dmem #(.START_ADDR(32'h8400_0000), .ADDR_WIDTH(`DMEM_ADDR_WIDTH)) data_mem (.i_clk(i_clk), .i_addr(bus_addr), .i_rden(dmem_rden), .i_wdata(bus_wdata), .i_bmsk(bus_bmsk), .i_wren(wren_dmem), .o_rdata(rdata_dmem));

	led led_dev (.i_clk(i_clk), .i_rstn(i_rstn), .i_addr(bus_addr[11:0]), .i_wdata(bus_wdata), .i_bmsk(bus_bmsk), .i_wren(wren_led), .o_rdata(rdata_led), .o_ledr(o_ledr), .o_ledg(o_ledg), .o_ledb(o_ledb));

	hex_display hex_dev (.i_clk(i_clk), .i_rstn(i_rstn), .i_addr(bus_addr[11:0]), .i_wdata(bus_wdata), .i_bmsk(bus_bmsk), .i_wren(wren_hex), .o_rdata(rdata_hex), .o_hex0(o_hex0), .o_hex1(o_hex1), .o_hex2(o_hex2), .o_hex3(o_hex3), .o_hex4(o_hex4), .o_hex5(o_hex5), .o_hex6(o_hex6), .o_hex7(o_hex7));

	sw_btn swkey_dev (.i_clk(i_clk), .i_rstn(i_rstn), .i_addr(bus_addr[11:0]), .i_sw(i_sw), .i_key(i_key), .o_rdata_sw(rdata_sw), .o_rdata_key(rdata_key));

	timer timer_dev (.i_clk(i_clk), .i_rstn(i_rstn), .i_addr(bus_addr[11:0]), .i_wdata(bus_wdata), .i_bmsk(bus_bmsk), .i_wren(wren_timer), .o_rdata(rdata_timer));

	gpio_ctrl gpio_dev (.i_clk(i_clk), .i_rstn(i_rstn), .i_addr(bus_addr[11:0]), .i_wdata(bus_wdata), .i_bmsk(bus_bmsk), .i_wren(wren_gpio), .i_gpio_in(i_gpio_in), .o_rdata(rdata_gpio), .o_gpio_out(o_gpio_out), .o_gpio_dir(o_gpio_dir));

	tb_device tb_dev (.i_addr(bus_addr[11:0]), .i_wdata(bus_wdata), .i_wren(wren_tb), .o_event_valid(o_event_valid), .o_event_data(o_event_data), .o_print_valid(o_print_valid), .o_print_char(o_print_char), .o_halt(o_halt));
//============================================================================================================//

endmodule