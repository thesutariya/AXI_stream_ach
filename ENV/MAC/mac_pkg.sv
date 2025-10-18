//====================================================
// mac_pkg.sv
// Package for MAC TX Agent components
//====================================================

`ifndef MAC_PKG_SV
`define MAC_PKG_SV

package mac_pkg;

  import uvm_pkg::*;
  `include "uvm_macros.svh"
import axi_str_master_pkg::*;
  // Include all MAC component files
  `include "mac_tx_seqs_item.sv"
  `include "mac_tx_seqs.sv"
  `include "mac_tx_seqr.sv"
  `include "conversion_class.sv"
  `include "mac_tx_monitor.sv"
  `include "mac_tx_agent.sv"

endpackage : mac_pkg

`endif

