module simple_bus (
    // with CPU core
	input  logic [31:0] i_addr,
	input  logic [31:0] i_wdata,
	input  logic [ 3:0] i_bmsk,
	input  logic        i_wren,
	output logic [31:0] o_rdata,
	input	 logic        i_clk,
	input  logic        i_rstn,
	input  logic				i_rden,

    // get data from peripheral
	input  logic [31:0] i_rdata_dmem,
	input  logic [31:0] i_rdata_led,
	input  logic [31:0] i_rdata_hex,
	input  logic [31:0] i_rdata_sw,
	input  logic [31:0] i_rdata_key,
	input  logic [31:0] i_rdata_timer,
	input  logic [31:0] i_rdata_gpio,

    // write to peripheral
	output logic [31:0] o_addr,
	output logic [31:0] o_wdata,
	output logic [ 3:0] o_bmsk,
	
    // write enable signal to peripheral
	output logic        o_wren_dmem,
	output logic        o_wren_led,
	output logic        o_wren_hex,
	output logic        o_wren_sw,
	output logic        o_wren_key,
	output logic        o_wren_timer,
	output logic        o_wren_gpio,
	output logic        o_wren_tb
);

//====================================DECLARATION==============================================================//
	wire [7:0] fieldsel;
//============================================================================================================//

//==========================================MODULE============================================================//
	addressdecoder addr_dec (.i_addr(i_addr), .o_fieldsel(fieldsel), .o_addr(o_addr));

	demuxsimplebus demux_bus (.i_wdata(i_wdata), .i_bmsk(i_bmsk), .i_wren(i_wren), .i_fieldsel(fieldsel), .o_wdata(o_wdata), .o_bmsk(o_bmsk), .o_wren_dmem(o_wren_dmem), .o_wren_led(o_wren_led), .o_wren_hex(o_wren_hex), .o_wren_sw(o_wren_sw), .o_wren_key(o_wren_key), .o_wren_timer(o_wren_timer), .o_wren_gpio(o_wren_gpio), .o_wren_tb(o_wren_tb));

	muxsimplebus mux_bus (.i_clk(i_clk), .i_rstn(i_rstn), .i_rden(i_rden), .i_fieldsel(fieldsel), .i_rdata_dmem(i_rdata_dmem), .i_rdata_led(i_rdata_led), .i_rdata_hex(i_rdata_hex), .i_rdata_sw(i_rdata_sw), .i_rdata_key(i_rdata_key), .i_rdata_timer(i_rdata_timer), .i_rdata_gpio(i_rdata_gpio), .o_rdata(o_rdata));
//============================================================================================================//

endmodule