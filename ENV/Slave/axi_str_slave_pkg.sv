`ifndef AXI_STR_SLAVE_PKG_SV
`define AXI_STR_SLAVE_PKG_SV

package axi_str_slave_pkg;

  import uvm_pkg::*;
  `include "uvm_macros.svh"
 import axi_str_master_pkg::*;


  // Slave definitions
  `include "axi_str_slv_seq_item.sv"
  `include "axi_str_slv_sequencer.sv"
  `include "axi_str_slv_base_sequence.sv"
  `include "axi_str_slv_drv_callback.sv"
  `include "axi_str_slv_user_callback.sv"
  `include "axi_str_slv_driver.sv"
  `include "axi_str_slv_monitor.sv"
  `include "axi_str_slv_config.sv"
  `include "axi_str_slv_agent.sv"
  `include "axi_str_slv_uvc.sv"

endpackage : axi_str_slave_pkg

`endif

