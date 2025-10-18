`ifndef AXI_TX_AGT_SV
`define AXI_TX_AGT_SV

class axi_tx_agt extends uvm_agent;

    `uvm_component_utils(axi_tx_agt)

    // Components
    axi_tx_seqr        seqr;
    axi_tx_monitor  monitor;
    axi_tx_driver    driver;

    // Virtual interface
    virtual axi_if vif;

    function new(string name, uvm_component parent);
      super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
       super.build_phase(phase);
       // Instantiate components
       seqr = axi_tx_seqr::type_id::create("seqr", this);
       monitor = axi_tx_monitor::type_id::create("monitor", this);
       driver = axi_tx_driver::type_id::create("driver", this);

     // Get virtual interface to driver and monitor
     if(!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif))
       `uvm_fatal("NOVIF", "virtual interface not set for agent")

     // Connect virtual interface to driver and monitor
     uvm_config_db#(virtual aix_if)::set(this, "driver", "vif", vif);
     uvm_config_db#(virtual axi_if)::set(this, "monitor","vif", vif);

     // Connect seqr to driver via seq_item_port
     uvm_config_db#(uvm_analysis_export #(mac_tx_seqs_item))::set(this, "seqr", "item_receive_export", seqr.item_receive_export);

     // Connect monitor to export for received data
    uvm_config_db#(uvm_analysis_export#(mac_tx_seqs_item))::set(this, "monitor", "from_mac_tx_seqr_export", seqr.item_receive_export);
    uvm_config_db#(uvm_analysis_port#(mac_tx_seqs_item))::set(this, "monitor", "from_axi_tx_monitor_ap", monitor.to_mac_tx_monitor_ap);
  endfunction

  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    // Connect sequencer to driver
    seqr.seq_item_port.connect(driver.seq_item_port);
  endfunction

endclass

`endif
