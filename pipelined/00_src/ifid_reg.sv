module ifid_reg #(
    parameter WIDTH = 32
)(
    input  wire    [WIDTH-1:0] if_pc_i,
    input  wire    [WIDTH-1:0] if_instruction_i,
    input  wire                if_predict_i,
    input  wire    [WIDTH-1:0] if_target_i,
    input  wire                clk_i,
    input  wire                en_i,
    input  wire                rst_ni,
    input  wire                fix_i,
    output logic   [WIDTH-1:0] id_pc_o,
    output logic   [WIDTH-1:0] id_instruction_o,
    output logic               id_predict_o,
    output logic   [WIDTH-1:0] id_target_o
);

//====================================DECLARATION==============================================================//

    reg [WIDTH-1:0] pc_reg;
    reg [WIDTH-1:0] instruction_reg;
    reg             predict_reg;
    reg [WIDTH-1:0] target_reg;

    assign id_pc_o          = pc_reg;
    assign id_instruction_o = instruction_reg;
    assign id_predict_o     = predict_reg;
    assign id_target_o      = target_reg;

//============================================================================================================//

//====================================COMBINATIONAL LOGIC=====================================================//



//============================================================================================================//

//=====================================SEQUENTIAL LOGIC=======================================================//

    always_ff @(posedge clk_i or negedge rst_ni) begin
        if (~rst_ni) begin
            pc_reg          <= '0;
            instruction_reg <= 32'h00000013; // ADDI x0, x0, 0 like nop
            predict_reg     <= 1'b0;
            target_reg      <= '0;
        end else if (fix_i) begin
            pc_reg          <= '0;
            instruction_reg <= 32'h00000013; // Ép thành NOP ngay lập tức khi có fix_signal
            predict_reg     <= 1'b0;
            target_reg      <= '0;
        end else if (en_i) begin
            pc_reg          <= if_pc_i;
            instruction_reg <= if_instruction_i;
            predict_reg     <= if_predict_i;
            target_reg      <= if_target_i;
        end
    end

//============================================================================================================//

endmodule