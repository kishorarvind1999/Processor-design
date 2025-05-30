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
  
  riscv_sbox sbox_i
  (
    .clk             ( clk        ),
    .rst_n           ( rst_n      ),
    .data_in         ( sbox_in    ),
    .result_out      ( sbox_out   )
  );


  always @(posedge clk) begin
    result_o = 0;
    if (!rst_n) begin
      result_o = 32'd0;
    end
    else if (enable_i) begin
      
      case (funct5)
        
        AES_32_ESMI: begin
//          case (bs_i)
//            2'd0: begin

//            end

//            2'd1: begin
              
//            end

//            2'd1: begin
              
//            end

//            2'd1: begin
              
//            end
//          endcase
            result_o = 32'h5EADBEEF;
        end
        
        
        AES_32_ESI: begin
          shift_amount = {1'd0, bs_i, 3'd0};
          sbox_in [7:0] = rs2_i >> shift_amount;
          result_temp = {24'd0, sbox_out} << shift_amount;
          result_o = rs1_i ^ result_temp;
        end
      endcase
    end
  end

  // always @(posedge clk) begin
  //   sbox_in = 8'h6c;
  //   result_o = {24'd0, sbox_out};
  // end

  assign ready_o = 1'b1;

endmodule

