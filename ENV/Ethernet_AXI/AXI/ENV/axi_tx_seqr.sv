////////////////////////////////////////////////////////////////////////////////////////////////
// File Name: axi_tx_seqr.sv
//   Author Name: Utsav Sutariya
//     Class Name: axi_tx_seqr
//        Description: it is take transaction from mac_tx_seqr and send to axi_tx_driver
//           Date : 04/10/2025
////////////////////////////////////////////////////////////////////////////////////////////////

`ifndef AXI_TX_SEQR_SV
`define AXI_TX_SEQR_SV

class axi_tx_seqr #(shortint DATA_SIZE=256, int USER_SIZE=32)
  extends axi_str_mas_sequencer #(DATA_SIZE, USER_SIZE);

  `uvm_component_param_utils(axi_tx_seqr #(DATA_SIZE,USER_SIZE))

  function new(string name = "axi_tx_seqr", uvm_component parent = null);
    super.new(name, parent);
  endfunction

endclass

`endif

