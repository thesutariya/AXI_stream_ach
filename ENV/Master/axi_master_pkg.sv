`ifndef AXI_STR_MASTER_PKG_SV
`define AXI_STR_MASTER_PKG_SV

package axi_str_master_pkg;

  import uvm_pkg::*;
  `include "uvm_macros.svh"

  // Master definitions
  `include "axi_str_mas_define.sv"
  `include "axi_str_mas_seq_item.sv"
  `include "axi_str_mas_base_sequence.sv"
  `include "axi_str_mas_sequencer.sv"
  `include "axi_str_mas_drv_callback.sv"
  `include "axi_str_mas_user_callback.sv"
  `include "axi_str_mas_driver.sv"
  `include "axi_str_mas_monitor.sv"
  `include "axi_str_mas_config.sv"
  `include "axi_str_mas_agent.sv"
  `include "axi_str_mas_uvc.sv"

endpackage : axi_str_master_pkg

`endif

