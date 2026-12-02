// Code your testbench here
// or browse Examples
// Code your testbench here
// or browse Examples
`include "uvm_macros.svh"
 import uvm_pkg::*;

`include "interface.sv"
`include "mem_test.sv"
module tb;
  
  bit clk;
  bit reset;
  // instantiate interface, DUT
  mem_intf intf(clk, reset);
  
  memory DUT(.clk(intf.clk), .reset(intf.reset), .addr(intf.addr), .wr_en(intf.wr_en),
             .rd_en(intf.rd_en), .wdata(intf.wdata), .rdata(intf.rdata));
  
  // generate the clock
  initial clk = 1'b1;
  always #5 clk = ~clk;
   
  initial begin 
    reset = 1;
    #10;
    reset =0;
  end

  initial begin
    uvm_config_db #(virtual mem_intf)::set(uvm_root::get(), "*", "vif", intf);
    //calling the test to start : this leads to excecution of phases
    run_test("mem_test");
  end
  // dumpfile
    
endmodule
