//////////////////////////////////////////////////////////////////////////////////////////////////
// File Name: mac_tx_seqr.sv 
//   Author Name: Utsav Sutariya
//     Class Name: mac_tx_seqr
//        Description: it's a mac_tx's sequencer class which can use for Handshaking Mechanism
//          Date: 02/10/2025
//////////////////////////////////////////////////////////////////////////////////////////////////


`ifndef MAC_TX_SEQR_SV
`define MAC_TX_SEQR_SV


class mac_tx_seqr extends uvm_sequencer #(mac_tx_seqs_item);
  `uvm_component_utils(mac_tx_seqr)

  // Handle for conversion sequence
//  conversion_class conv_seq;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  // Connection setup function (test ya env me call hoga)
 // function void configure_conversion_seq(conversion_class seq);
    //conv_seq = seq;
  //endfunction
/*
  // Send item to conversion layer instead of driver
  task send_to_conversion(mac_tx_seqs_item item);
    if (conv_seq != null) begin
      `uvm_info(get_name(), "Forwarding MAC item to Conversion Sequence", UVM_LOW)
      conv_seq.receive_item(item); // conversion_seq ke function ko call karega
    //  conv_seq.up_seqr = p_sequencer.mac_tx_seqr;
     
    end else begin
      `uvm_error(get_name(), "Conversion sequence handle not configured!")
    end
  endtask
  */
endclass

`endif

