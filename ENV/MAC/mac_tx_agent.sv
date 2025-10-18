

`ifndef MAC_TX_AGENT_SV
`define MAC_TX_AGENT_SV

class mac_tx_agent #(type SEQ_ITEM_T = mac_tx_seqs_item) extends uvm_agent;

  `uvm_component_param_utils(mac_tx_agent #(SEQ_ITEM_T))

  // Handles
  mac_tx_seqr mac_tx_seqr_h;
  mac_tx_monitor #(SEQ_ITEM_T)  mac_tx_monitor_h;
  conversion_class  conv_h;
  uvm_sequencer #(axi_str_mas_seq_item) axi_seqr;

   

  function new(string name = "mac_tx_agent", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    mac_tx_seqr_h = mac_tx_seqr::type_id::create("mac_tx_seqr_h", this);
    mac_tx_monitor_h = mac_tx_monitor#(SEQ_ITEM_T)::type_id::create("mac_tx_monitor_h", this);
   conv_h = conversion_class::type_id::create("conv_h");
  endfunction

  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    conv_h.up_seqr=this.mac_tx_seqr_h;
    // MAC agent monitor/driver connections (if needed) can go here
  endfunction


  //task run_phase(uvm_phase phase);
    //     conv_h.start(axi_seqr);
  //endtask 

   //function void connect_to_dut_agent(uvm_sequencer #(axi_str_mas_seq_item) axi_mas_seqr);
//	this.axi_seqr = axi_mas_seqr;
  //             //$display("Point to axi_agent sqr");
    // endfunction : connect_to_dut_agent
  
 

   

   

 

endclass

`endif

