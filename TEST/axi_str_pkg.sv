/* -.-.-.-.-.-.-.-.-.-.-.-.-.-.-.-.-.-.-.-.

* File Name : axi_str_pkg.sv

* Purpose : all component, object and interface 

* Creation Date : 04-05-2024

* Last Modified :

* Created By :  

_._._._._._._._._._._._._._._._._._._._._.*/


`ifndef AXI_STR_PKG_SV
`define AXI_STR_PKG_SV

package axi_str_pkg;

  import uvm_pkg::*;
  `include "uvm_macros.svh"

  // Import environment package
  import axi_str_master_pkg::*;
  import mac_pkg::*;

  import axi_str_env_pkg::*;

  // Include the base test
  `include "axi_str_mas_base_test.sv"

endpackage : axi_str_pkg

`endif

