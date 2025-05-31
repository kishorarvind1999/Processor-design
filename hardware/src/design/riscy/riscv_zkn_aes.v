//`include "riscv_defines.v"
module riscv_zkn_aes
#(
  `include "riscv_defines.v"
  parameter SHARED_INT_DIV = 0,
  parameter FPU            = 0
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
//          shift_amount = {1'd0, bs_i, 3'd0};
//          sbox_in [7:0] = rs2_i >> shift_amount;
//          result_temp = {24'd0, sbox_out} << shift_amount;
//          result_o = rs1_i ^ result_temp;
          result_o = 32'h5A5A; // Insert ESMI logic here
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

endmodule

