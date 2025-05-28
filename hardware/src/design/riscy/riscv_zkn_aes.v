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

  // // Set ready flag high when module is active
  // reg aes_local_ready;  

  // always @(*) begin
  //   aes_local_ready = 1'b0;
  //   result_o = 0;
  //   if (!rst_n) begin
  //     aes_local_ready = 1'b0;
  //     result_o = 32'd0;
  //   end
  //   else if (enable_i) begin
  //     aes_local_ready = 1'b1;
  //     case (bs_i)
  //       2'd0: result_o = {24'd0, rs2_i[7:0]};
  //       2'd1: result_o = {24'd0, rs2_i[15:8]};
  //       2'd2: result_o = {24'd0, rs2_i[23:16]};
  //       2'd3: result_o = {24'd0, rs2_i[31:24]};
  //     endcase
  //   end
  // end

  // assign ready_o = aes_local_ready;

  always @(*) begin
    if (enable_i)
      result_o = {27'd0, funct5};
    else
      result_o = 32'h12345678;
  end

  assign ready_o = 1'b1;

endmodule

