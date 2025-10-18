////////////////////////////////////////////////////////////////////////////////////////////////
// File Name: axi_tx_driver.sv
//   Author Name: Utsav Sutariya
//     Class Name: axi_tx_driver
//        Description: it is take transaction from axi_tx_seqr and send to DUT
//           Date : 05/10/2025
////////////////////////////////////////////////////////////////////////////////////////////////


`ifndef AXI_TX_DRIVER_SV
`define AXI_TX_DRIVER_SV

class axi_tx_driver #(shortint DATA_SIZE=256, int USER_SIZE=32) extends axi_str_mas_driver #(axi_str_mas_seq_item #(DATA_SIZE, USER_SIZE));

  virtual axi_if #(DATA_SIZE, USER_SIZE) axi_vif;
  axi_tx_seqr aseqrh;

  function new(string name = "axi_tx_driver", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  virtual task run_phase(uvm_phase phase);
   // axi_tx_seqr #(DATA_SIZE, USER_SIZE) req;
     axi_str_mas_seq_item #(DATA_SIZE, USER_SIZE) req;
   
    forever begin
      aseqrh.get_next_item(req);    // Directly get transaction from sequencer
      drive_axi(req);        // Drive the item
      item_done();           // Inform sequencer of completion
    end
  endtask

  virtual task drive_axi(axi_str_mas_seq_item #(DATA_SIZE, USER_SIZE) req);
    for (int i = 0; i < req.tdataq.size(); i++) begin
      axi_vif.tdata  <= req.tdataq[i];
      axi_vif.tvalid <= 1;
      axi_vif.tlast  <= (i == req.tdataq.size()-1);
      @(posedge axi_vif.clk);
      wait (axi_vif.tready == 1);
    end
    axi_vif.tvalid <= 0;
    axi_vif.tlast  <= 0;
  endtask

endclass

`endif

