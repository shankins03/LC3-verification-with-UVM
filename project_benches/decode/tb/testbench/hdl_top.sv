module hdl_top;
  
  import uvm_pkg::*;
  import decode_in_if_pkg::*;
  import decode_out_if_pkg::*;
  `include "uvm_macros.svh"

  // inputs
  bit clk;
  bit reset;

  // Decode Input and output interfaces
  decode_in_if decode_in_if0(.clock(clk), .reset(reset));
  decode_out_if decode_out_if0(.clock(clk), .reset(reset), .enable_decode(decode_in_if0.enable_decode));

  // Decode Driver BFM instantiation
  decode_in_driver_bfm driver_bfm(.bus(decode_in_if0.driver_port));

  // Decode input monitor BFM instantiation
  decode_in_monitor_bfm monitor_bfm(.bus(decode_in_if0.monitor_port));

  // Decode output monitor BFM instantiation
  decode_out_monitor_bfm out_monitor_bfm(.bus(decode_out_if0.monitor_port));

  // Decode dut (Decode)
  Decode dut (
    .clock(clk),  
    .reset(reset), 
    .enable_decode(decode_in_if0.enable_decode),
    .dout(decode_in_if0.dout),
    .npc_in(decode_in_if0.npc_in),
    .W_Control(decode_out_if0.W_Control),
    .Mem_Control(decode_out_if0.Mem_Control),
    .E_Control(decode_out_if0.E_Control),
    .IR(decode_out_if0.IR_dout),
    .npc_out(decode_out_if0.npc_out)
  );

  // Clock gen
  initial forever #5ns clk = ~clk;
  
  // Reset gen
  initial begin
    reset = 1;
    repeat(5) @(posedge clk);
    reset = 0;
  end

  // Set up UVM config DB for BFMs
  initial begin
    uvm_config_db#(virtual decode_in_monitor_bfm)::set(null, "*", "monitor_bfm", monitor_bfm);
    uvm_config_db#(virtual decode_in_driver_bfm)::set(null, "*", "driver_bfm", driver_bfm);
    uvm_config_db#(virtual decode_out_monitor_bfm)::set(null, "*", "monitor_bfm", out_monitor_bfm);
  end
  
  

endmodule