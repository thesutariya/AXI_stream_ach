`ifndef MAC_AXI_ENV_SV
`define MAC_AXI_ENV_SV


class mac_axi_env #(shortint DATA_SIZE=32, int USER_SIZE=32) extends uvm_env;

  `uvm_component_utils(mac_axi_env)

  // Components
  axi_str_mas_uvc master_uvc;
  mac_tx_agent               mac_agent_h;
  axi_str_mas_agent #(DATA_SIZE,USER_SIZE) axi_agent_h;
 // conversion_class           conv_seq_h;
  // mac_tx_seqs #(mac_pkg::mac_tx_seqs_item) seq_h;


  function new(string name="mac_axi_env", uvm_component parent=null);
    super.new(name, parent);
  endfunction

  //---------------------------------------
  // Build Phase
  //---------------------------------------
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);


      master_uvc = axi_str_mas_uvc #(.DATA_SIZE(32), .USER_SIZE(32))::type_id::create("master_uvc", this);
  

    //  Create MAC agent
    mac_agent_h = mac_tx_agent #(mac_tx_seqs_item) ::type_id::create("mac_agent_h", this);

    //  Create AXI agent
    axi_agent_h = axi_str_mas_agent #(32,32)::type_id::create("axi_agent_h", this);

  `uvm_info(get_full_name(), "Building MAC Agent", UVM_LOW)
  `uvm_info(get_full_name(), "Building AXI Agent", UVM_LOW)
    //  Create conversion sequence
   // conv_seq_h = conversion_class::type_id::create("conv_seq_h");

 // seq_h = mac_tx_seqs#(mac_pkg::mac_tx_seqs_item)::type_id::create("seq_h");

  endfunction

  //---------------------------------------
  // Run Phase
  //---------------------------------------



//  function void connect_phase(uvm_phase phase);
//	    super.connect_phase(phase);
  //	mac_agent_h.connect_to_dut_agent(axi_agent_h.master_seqr);
 // endfunction
 
  
  
  task run_phase(uvm_phase phase);
 //  phase.raise_objection(this);

    //  Connect MAC sequencer to conversion class
  //  conv_seq_h.up_seqr = mac_agent_h.mac_tx_seqr_h;

    //  Start conversion sequence on AXI sequencer
     mac_agent_h.conv_h.start(axi_agent_h.master_seqr);

  //  phase.drop_objection(this);
 endtask

endclass

`endif

