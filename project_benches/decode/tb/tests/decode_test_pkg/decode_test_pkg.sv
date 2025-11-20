package decode_test_pkg;

  import uvm_pkg::*;
  import decode_in_if_pkg::*;
  import decode_out_if_pkg::*;
  import decode_env_pkg::*;
  import lc3_prediction_pkg::*;
  `include "uvm_macros.svh"

  // Include test class from verification_ip/src directory
  `include "../../../verification_ip/src/decode_in_test.svh"

endpackage
