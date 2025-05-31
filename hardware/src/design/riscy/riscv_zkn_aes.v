
module riscv_zkn_aes
#(
    `include "riscv_defines.v"
    parameter DUMMY = 0
)(
    input clk,
    input rst_n,
    input enable_i,
    input [31:0] rs1_i,
    input [31:0] rs2_i,
    input [4:0] funct5,
    input [1:0] bs_i,
    output reg [31:0] result_o,
    output ready_o
);

    // s-box signals
    reg [7:0] sbox_in;
    wire [7:0] sbox_out;

    reg [5:0] shift_amount;
    reg [31:0] result_temp;
    //reg [31:0] rotate_hold;


    // AES SBOX
    riscv_sbox sbox_i
    (
        .clk             ( clk        ),
        .rst_n           ( rst_n      ),
        .data_in         ( sbox_in    ),
        .result_out      ( sbox_out   )
    );


    always @(*) begin
        if (enable_i) begin
            //result_o = 32'hA5A5;
            result_o = 32'h0;
            case (funct5)
                AES_32_ESMI: begin
                    shift_amount = {1'd0, bs_i, 3'd0};
                    sbox_in [7:0] = rs2_i >> shift_amount;
                    result_temp = {gfmul(sbox_out, 8'h3), sbox_out, sbox_out, gfmul(sbox_out, 8'h2)};
                    //rotate_hold = result_temp;
                    result_o = rs1_i ^ (result_temp << shift_amount) ^ (result_temp >> (6'd32 - shift_amount));
                end
                AES_32_ESI: begin
                    shift_amount = {1'd0, bs_i, 3'd0};
                    sbox_in [7:0] = rs2_i >> shift_amount;
                    result_temp = {24'd0, sbox_out} << shift_amount;
                    result_o = rs1_i ^ result_temp;
                    //result_o = 32'h3C3C;
                end
                default: begin
                    //result_o = 32'hC3C3;
                    result_o = 32'h0;
                end
            endcase

        end else begin
            //result_o = 32'h6969;
            result_o = 32'h0;
        end
    end

    assign ready_o = 1'b1;

    function automatic [7:0] xt2;
        input [7:0] x;
        begin
            xt2 = (x << 1) ^ ((x[7] == 1'b1) ? 8'h1b : 8'h0);
        end
    endfunction

    function automatic [7:0] gfmul;
        input [7:0] x, y;
        begin
            gfmul = ((y[0] == 1'b1) ? x : 8'b0) ^
            ((y[1] == 1'b1) ? xt2(x) : 8'b0) ^
            ((y[2] == 1'b1) ? xt2(xt2(x)) : 8'b0) ^
            ((y[3] == 1'b1) ? xt2(xt2(xt2(x))) : 8'b0);
        end
    endfunction

endmodule
