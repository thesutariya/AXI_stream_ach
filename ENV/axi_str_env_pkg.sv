/* -.-.-.-.-.-.-.-.-.-.-.-.-.-.-.-.-.-.-.-.

* File Name : axi_str_env_pkg.sv

* Purpose : make package of file

* Creation Date : 04-05-2024

* Last Modified :

* Created By :  

_._._._._._._._._._._._._._._._._._._._._.*/


`ifndef AXI_STR_ENV_PKG_SV
`define AXI_STR_ENV_PKG_SV

`include "axi_str_inf.sv"

package axi_str_env_pkg;

  import uvm_pkg::*;
  `include "uvm_macros.svh"

  // Import Master, Slave, and MAC packages
  import axi_str_master_pkg::*;
//  import axi_str_slave_pkg::*;
  import mac_pkg::*;

  // Include environment class
  `include "mac_axi_env.sv"

endpackage : axi_str_env_pkg

`endif

