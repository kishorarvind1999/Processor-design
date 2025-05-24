/* # ########################################################################
# Copyright (C) 2019, Xilinx Inc - All rights reserved

# Licensed under the Apache License, Version 2.0 (the "License"). You may
# not use this file except in compliance with the License. A copy of the
# License is located at

#     http://www.apache.org/licenses/LICENSE-2.0

# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS, WITHOUT
# WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied. See the
# License for the specific language governing permissions and limitations
# under the License.
# ######################################################################## */

`timescale 1ns / 1ps

module zynq_tb;

    reg [31:0] base_addr  = 32'h4000_0000;
    reg [31:0] off_set    = 32'h0000_4320;
    reg [31:0] addr = 32'h4000_0000;
    reg [31:0] base_addr_data       = 32'h4200_0000;
    reg [31:0] base_addr_reboot     = 32'h4000_8000;
    reg [31:0] base_addr_reg_bank   = 32'h4000_9000;
    reg [31:0] expected_result_addr = base_addr_data + 32'h2030;
    reg [31:0] result_addr          = base_addr_data + 32'h2040;
    //reg [31:0] end_test_mem_snoop_addr = 32'h4000_9000;
    reg tb_ACLK;
    reg tb_ARESETn;
   
    wire temp_clk;
    wire temp_rstn;
    wire sys_clk;
    wire sys_rstn; 
   
    reg [31:0] expected_datas [0:3] = '{32'h1409A5FB, 32'h1FF44B71, 32'hBEAA252E, 32'h0F08F9AA};
    reg [31:0] read_data[0:3];
    reg [31:0] end_read_data;
    reg [31:0] write_data;
    //wire [3:0] leds;
    reg resp; 
    
    // Debug signals for core interface
    wire        core_instr_req;
    wire [31:0] core_instr_addr;
    wire [31:0] core_instr_rdata;
    wire        core_instr_gnt;
    wire        core_instr_rvalid;
    
    // Debug signals for data interface
    wire [31:0] dat_addr;
    wire [3:0]  dat_wen;
    wire [31:0] dat_rdata;
    wire [31:0] dat_wdata;
    
    // Debug signals for control
    wire        fetch_enable;
    wire        core_busy;
    
    //------------------------------------------------------------------------
    // Address map:
    //------------------------------------------------------------------------   

    // 0x4000_0000 - 0x4000_7FFF: Instruction memory
    // 0x4200_0000 - 0x4200_7FFF: Data memory
    // - 0x4200_2000: [31:0]: End sequence
    // - 0x4200_2004: [31:0]: Ciphertext matches expected
    // - 0x4200_2030: [31:0]: Expected ciphertext [0]
    // - 0x4200_2034: [31:0]: Expected ciphertext [1]
    // - 0x4200_2038: [31:0]: Expected ciphertext [2]
    // - 0x4200_203C: [31:0]: Expected ciphertext [3]
    // - 0x4200_2040: [31:0]: Calculated ciphertext [0]
    // - 0x4200_2044: [31:0]: Calculated ciphertext [1]
    // - 0x4200_2048: [31:0]: Calculated ciphertext [2]
    // - 0x4200_204C: [31:0]: Calculated ciphertext [3]
    // 0x4000_8000  - 0x4000_8FFF: Reboot riscv
    // - 0x4000_8010: [0]: Reboot riscv
    // - 0x4000_8010: [4]: Fetch enable riscv
    // 0x4000_9000  - 0x4000_9FFF: Register bank
    // - 0x4000_9000: [0]: End sequence detected
    // - 0x4000_9004: [31:0]: Number of clk cycles from fetch enable to end sequence detected
    
    // Task definitions
    task main_core_execution();
        $display("Setting fetch_enable pin of the riscv to 1...");
        // Control fetch_enable via Zynq VIP write_data call
        zynq_sys.processing_system7_0.inst.write_data((zynq_tb.base_addr_reboot + 8'h10), 4, 32'h0000_0010, zynq_tb.resp);
        repeat(5) @(posedge zynq_tb.sys_clk);
        
        // We check the register connected to the mem_snoop until it detects the end sequence being written to memory (0x102000 = 0xDEADBEEF)
        repeat (8000) begin
            // Read from data memory at the end sequence address
            if (zynq_tb.dat_addr == (zynq_tb.base_addr_data + 32'h2000) && 
                zynq_tb.dat_wdata == 32'hDEADBEEF) begin
                break;
            end
            #400;
        end
        
        $display("Setting fetch_enable pin of the riscv to 0...");
        // Control fetch_enable via Zynq VIP write_data call
        zynq_sys.processing_system7_0.inst.write_data((zynq_tb.base_addr_reboot + 8'h10), 4, 32'h0000_0000, zynq_tb.resp);
        repeat(5) @(posedge zynq_tb.sys_clk);

        // Lets double check that the end sequence was written to the right address
        if (zynq_tb.dat_addr != (zynq_tb.base_addr_data + 32'h2000) || 
            zynq_tb.dat_wdata != 32'hDEADBEEF) begin
            $error ("End sequence 0xDEADBEEF was not found in memory");
            $display ("End sequence 0xDEADBEEF was not found in memory, last write was to %h with value %h", 
                    zynq_tb.dat_addr, zynq_tb.dat_wdata);
        end else begin
            $display ("End sequence detected at correct address");
        end

        // Lets read expected ciphertext
        for (int i=0; i<4; i++) begin
            // Wait for read at expected address
            wait(zynq_tb.dat_addr == (zynq_tb.expected_result_addr + (32'h4*i)));
            zynq_tb.expected_datas[i] = zynq_tb.dat_rdata;
            $display("Expected ciphertext (%0h): %0h", zynq_tb.expected_result_addr + (32'h4*i), zynq_tb.expected_datas[i]);
        end

        // Lets read calculated ciphertext
        for (int i=0; i<4; i++) begin
            // Wait for read at result address
            wait(zynq_tb.dat_addr == (zynq_tb.result_addr + (32'h4*i)));
            zynq_tb.read_data[i] = zynq_tb.dat_rdata;
            $display("Calculated ciphertext (%0h): %0h", zynq_tb.result_addr + (32'h4*i), zynq_tb.read_data[i]);
        end

        if(zynq_tb.read_data == zynq_tb.expected_datas) begin
        $display ("Test PASSED");
        end else begin
        $error ("Test FAILED");
        end
        #400;
    endtask

    task test_read_data_memory();
        // Read addresses from data memory:
        zynq_tb.addr = zynq_tb.base_addr_data;
        @(posedge zynq_tb.sys_clk);
        for (int i = 0; i < 5; i++) begin
            // Wait for read at current address
            wait(zynq_sys.dat_addr == zynq_tb.addr);
            zynq_tb.read_data[0] = zynq_sys.dat_rdata;
            $display("Read data (%0h): %0h", zynq_tb.addr, zynq_tb.read_data[0]);
            zynq_tb.addr += 32'h4;
            repeat(5) @(posedge zynq_tb.sys_clk);
        end
    endtask
    
    initial 
    begin       
        tb_ACLK = 1'b0;
    end
    
    //------------------------------------------------------------------------
    // Simple Clock Generator
    //------------------------------------------------------------------------
    
    always #10 tb_ACLK = !tb_ACLK;


    //------------------------------------------------------------------------
    // Main body of the testbench
    //------------------------------------------------------------------------   
    initial
    begin
        zynq_sys.processing_system7_0.inst.set_debug_level_info(0);

        $display ("running the zynq_tb");
        tb_ARESETn = 1'b0;
        repeat(20)@(posedge tb_ACLK);        
        tb_ARESETn = 1'b1;
        @(posedge tb_ACLK);
        
        repeat(5) @(posedge tb_ACLK);
          
        //Reset the PL
        zynq_sys.processing_system7_0.inst.fpga_soft_reset(32'h1);
        zynq_sys.processing_system7_0.inst.fpga_soft_reset(32'h0);
		#2000
		#200
        
        main_core_execution();

        $display ("Simulation completed");
        $stop;
    end

    assign temp_clk = tb_ACLK;
    assign temp_rstn = tb_ARESETn;
    assign sys_clk = zynq_sys.HCLK;
    assign sys_rstn = zynq_sys.HRESETn;
   
    // Connect debug signals for core interface
    assign core_instr_req = zynq_sys.core_instr_req;
    assign core_instr_addr = zynq_sys.core_instr_addr;
    assign core_instr_rdata = zynq_sys.core_instr_rdata;
    assign core_instr_gnt = zynq_sys.core_instr_gnt;
    assign core_instr_rvalid = zynq_sys.core_instr_rvalid;
    
    // Connect debug signals for data interface
    assign dat_addr = zynq_sys.dat_addr;
    assign dat_wen = zynq_sys.dat_wen;
    assign dat_rdata = zynq_sys.dat_rdata;
    assign dat_wdata = zynq_sys.dat_wdata;
    
    // Connect debug signals for control
    assign fetch_enable = zynq_sys.fetch_enable_i;
    assign core_busy = zynq_sys.core_busy_o;
    
    // Add waveform monitoring for debug signals
    initial begin
        $monitor("Time=%t\nINSTR: req=%b addr=%h data=%h gnt=%b rvalid=%b\nDATA: addr=%h wen=%h rdata=%h wdata=%h\nCTRL: fetch_en=%b busy=%b\n",
                 $time, 
                 core_instr_req, core_instr_addr, core_instr_rdata, core_instr_gnt, core_instr_rvalid,
                 dat_addr, dat_wen, dat_rdata, dat_wdata,
                 fetch_enable, core_busy);
    end
   
    riscv_wrapper zynq_sys(
        .DDR_addr(),
        .DDR_ba(),
        .DDR_cas_n(),
        .DDR_ck_n(),
        .DDR_ck_p(),
        //.DDR_cke(),
        .DDR_cs_n(),
        .DDR_dm(),
        .DDR_dq(),
        .DDR_dqs_n(),
        .DDR_dqs_p(),
        .DDR_odt(),
        .DDR_ras_n(),
        .DDR_reset_n(),
        .DDR_we_n(),
        .FIXED_IO_ddr_vrn(),
        .FIXED_IO_ddr_vrp(),
        .FIXED_IO_mio(),
        .FIXED_IO_ps_clk(temp_clk),
        .FIXED_IO_ps_porb(temp_rstn ),
        .FIXED_IO_ps_srstb(temp_rstn)
        //.ext_reset(tb_ARESETn)
    );
    
endmodule

