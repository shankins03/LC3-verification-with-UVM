module hvl_top;
  // import packages
  import uvm_pkg::*;
  import decode_in_if_pkg::*;
  import decode_out_if_pkg::*;
  import decode_test_pkg::*;
  import lc3_prediction_pkg::*;
  `include "uvm_macros.svh"

  // run uvm test
  initial begin
    run_test("test_top");
  end

endmodule
