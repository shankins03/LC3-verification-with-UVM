package decode_out_if_pkg;
  import uvm_pkg::*;
  `include "uvm_macros.svh"
  
  // Ensure opcode typedefs are available to decode_out_transaction
  `include "../../../verification_ip/src/decode_types.svh"
  `include "../../../verification_ip/src/decode_out_transaction.svh"
  `include "../../../verification_ip/src/decode_out_config.svh"
  `include "../../../verification_ip/src/decode_out_monitor.svh"
  `include "../../../verification_ip/src/decode_out_agent.svh"
  
endpackage