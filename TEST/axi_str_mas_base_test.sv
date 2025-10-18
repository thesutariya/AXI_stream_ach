/* -.-.-.-.-.-.-.-.-.-.-.-.-.-.-.-.-.-.-.-.

* File Name : axi_str_mas_base_test.sv

* Purpose : build and run sequence

* Creation Date : 04-05-2024

* Last Modified :

* Created By :  

_._._._._._._._._._._._._._._._._._._._._.*/

`ifndef AXI_STR_MAS_BASE_TEST_SV
`define AXI_STR_MAS_BASE_TEST_SV




class axi_str_mas_base_test extends uvm_test;
  `uvm_component_utils(axi_str_mas_base_test)

  // UVCs
  axi_str_mas_uvc  master_uvc;
//  axi_str_slv_uvc  slave_uvc;

  // Configs
  axi_str_mas_config axi_cfg;
 // axi_str_slv_config slv_cfg;

  // Environment
   mac_axi_env env;
   mac_tx_seqs #(mac_tx_seqs_item) seq_h;


  // -----------------------------
  // Constructor
  // -----------------------------
  function new(string name = "axi_str_mas_base_test", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  // -----------------------------
  // Build Phase
  // -----------------------------
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // -----------------------------
    // Master Config
    // -----------------------------
   axi_cfg = axi_str_mas_config::type_id::create("axi_cfg");
    axi_cfg.no_of_axis_mas = 0; 
    axi_cfg.is_active      = UVM_ACTIVE;

    uvm_config_db#(axi_str_mas_config)::set(this, "*", "m_cfg", axi_cfg);
    uvm_config_db#(axi_str_mas_config)::set(this, "*", "no_master", axi_cfg);
     // -----------------------------
    /*// Slave Config
    // -----------------------------
    slv_cfg = axi_str_slv_config::type_id::create("slv_cfg", this);
    slv_cfg.is_active = UVM_ACTIVE;

     slv_cfg.no_of_axis_slv = 1;
    uvm_config_db#(axi_str_slv_config)::set(this, "*", "no_slave", slv_cfg);
    uvm_config_db#(axi_str_slv_config)::set(this, "*", "s_cfg", slv_cfg);

    // Create Slave UVC
    slave_uvc = axi_str_slv_uvc#(32,32)::type_id::create("slave_uvc", this);
  */
    // -----------------------------
    // Environment
    // -----------------------------
    env = mac_axi_env#()::type_id::create("env", this);
    seq_h = mac_tx_seqs#(mac_pkg::mac_tx_seqs_item)::type_id::create("seq_h");

  endfunction

  // -----------------------------
  // End of Elaboration
  // -----------------------------
  function void end_of_elaboration_phase(uvm_phase phase);
    uvm_top.print_topology();
  endfunction

  // -----------------------------
  // Run Phase
  // -----------------------------
  task run_phase(uvm_phase phase);
    phase.raise_objection(this);

    `uvm_info(get_type_name(), "Running AXI Master Base Test...", UVM_LOW)

    // Start top-level sequence
    seq_h.start(env.mac_agent_h.mac_tx_seqr_h);

    phase.drop_objection(this);
  endtask

endclass : axi_str_mas_base_test

`endif

