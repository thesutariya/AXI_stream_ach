`ifndef AXI_TX_AGENT_SV
`define AXI_TX_AGENT_SV

class axi_tx_agent #(shortint DATA_SIZE=32, int USER_SIZE=32) extends uvm_agent;

  // Virtual interface for AXI
  virtual axi_if #(DATA_SIZE, USER_SIZE) axi_vif;

  // Configuration object for agent mode (active/passive)
  axi_tx_config axi_cfg;

  // Component handles
  axi_tx_driver    #(DATA_SIZE, USER_SIZE) axi_drv;
  axi_tx_monitor   #(DATA_SIZE, USER_SIZE) axi_mon;
  axi_tx_sequencer #(DATA_SIZE, USER_SIZE) axi_seqr;

  `uvm_component_param_utils(axi_tx_agent #(DATA_SIZE, USER_SIZE))

  function new(string name = "axi_tx_agent", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    // Get config object
    if (!uvm_config_db #(axi_tx_config)::get(this, "", "axi_cfg", axi_cfg))
      `uvm_fatal(get_full_name(), "AXI agent config not available!")

    // Get virtual interface
    if (!uvm_config_db #(virtual axi_if #(DATA_SIZE, USER_SIZE))::get(this, "", "axi_vif", axi_vif))
      `uvm_fatal(get_full_name(), "AXI agent interface not available!")

    // Instantiate components based on agent mode
    if (axi_cfg.is_active == UVM_ACTIVE) begin
      axi_drv  = axi_tx_driver #(DATA_SIZE, USER_SIZE)::type_id::create("axi_drv", this);
      axi_seqr = axi_tx_sequencer #(DATA_SIZE, USER_SIZE)::type_id::create("axi_seqr", this);
    end
    axi_mon = axi_tx_monitor #(DATA_SIZE, USER_SIZE)::type_id::create("axi_mon", this);
  endfunction

  function void connect_phase(uvm_phase phase);
    if (axi_cfg.is_active == UVM_ACTIVE) begin
      axi_drv.seq_item_port.connect(axi_seqr.seq_item_export);
      axi_drv.axi_vif = axi_vif;
    end
    axi_mon.vif = axi_vif;
  endfunction

endclass
`endif

