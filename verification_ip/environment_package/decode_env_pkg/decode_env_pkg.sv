package decode_env_pkg;
  import uvm_pkg::*;
  import decode_in_if_pkg::*;
  import decode_out_if_pkg::*;
  // import decode_types::*;
  `include "uvm_macros.svh"
  
  `include "../../../verification_ip/src/decode_predictor.svh"
  `include "../../../verification_ip/src/decode_scoreboard.svh"
  `include "../../../verification_ip/src/decode_env_configuration.svh"
  `include "../../../verification_ip/src/decode_environment.svh"
  

endpackage