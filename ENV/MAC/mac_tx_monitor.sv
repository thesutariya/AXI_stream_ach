`ifndef MAC_TX_MONITOR_SV
`define MAC_TX_MONITOR_SV

class mac_tx_monitor #(type SEQ_ITEM_T = mac_tx_seqs_item) extends uvm_component;

  // Analysis import for data reception from axi_tx_monitor
  uvm_analysis_imp #(axi_str_mas_seq_item #(32,32), mac_tx_monitor #(SEQ_ITEM_T)) axi_mon_imp;

  // Constructor and registration
  `uvm_component_param_utils(mac_tx_monitor #(SEQ_ITEM_T))

  function new(string name="mac_tx_monitor", uvm_component parent=null);
    super.new(name, parent);
    axi_mon_imp = new("axi_mon_imp", this);
  endfunction

  // 'write' method: gets transaction from axi_tx_monitor
  virtual function void write(axi_str_mas_seq_item #(32,32) t);
    // Properly formatted transaction printing
    `uvm_info("MAC_TX_MONITOR", $sformatf("[MAC_MON] tdata_q: %0p, tuser: %0h, pkt_len: %0d, start: %0f, end: %0f", 
      t.tdata_q, t.tuser, t.pkt_len, t.pkt_start_time_ps, t.pkt_end_time_ps), UVM_MEDIUM)
  endfunction

endclass

`endif
