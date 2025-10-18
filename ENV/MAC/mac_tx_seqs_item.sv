////////////////////////////////////////////////////////////////////////////////////////////////
// File Name: mac_tx_seqs_item.sv
//   Author Name: Utsav Sutariya
//     Class Name: mac_tx_seqs_item
//        Description: it's define a mac transaction item which can be randomize for our transaction
//           Date : 30/09/2025
////////////////////////////////////////////////////////////////////////////////////////////////

`ifndef MAC_TX_SEQS_ITEM_SV
`define MAC_TX_SEQS_ITEM_SV

class mac_tx_seqs_item extends uvm_sequence_item;

  // Ethernet Frame Fields
  randc bit [47:0] da;        // Destination Address 
  randc bit [47:0] sa;        // Source Address 
  randc bit [15:0] tci_vlan;  // VLAN Tag Control Info 
  randc bit [15:0] etype;     // Ethertype 
  randc bit [7:0]  payload[]; // Payload Data 
  randc bit [31:0] fcs;       // Frame Check Sequence (CRC)

  // Register class and fields for factory, printing, and copy/compare
  `uvm_object_utils_begin(mac_tx_seqs_item)
    `uvm_field_int   (da,        UVM_ALL_ON)
    `uvm_field_int   (sa,        UVM_ALL_ON)
    `uvm_field_int   (tci_vlan,  UVM_ALL_ON)
    `uvm_field_int   (etype,     UVM_ALL_ON)
    `uvm_field_array_int (payload, UVM_ALL_ON)
    `uvm_field_int   (fcs,       UVM_ALL_ON)
  `uvm_object_utils_end

  function new(string name = "mac_tx_seqs_item");
    super.new(name);
  endfunction

endclass

`endif

