
`ifndef AXI_TX_MONITOR_SV
`define AXI_TX_MONITOR_SV

class axi_tx_monitor #(shortint DATA_SIZE=32, int USER_SIZE=32)  extends axi_str_mas_monitor #(DATA_SIZE, USER_SIZE);

  uvm_analysis_port #(axi_str_mas_seq_item #(DATA_SIZE, USER_SIZE)) mac_mon_port;

  // Constructor
  function new(string name = "axi_tx_monitor", uvm_component parent = null);
    super.new(name, parent);
    mac_mon_port = new("mac_mon_port", this);
  endfunction

  // Overriding sample_data to print and forward
  virtual task sample_data();
    super.sample_data(); // Call parent monitor ka sampling logic

    // Loop for every sampled item
    foreach (data_sample[i]) begin
      // Print transaction
      `uvm_info("TX_MONITOR_PRINT", $sformatf("Driven TX Item: %0s", data_sample[i].sprint()), UVM_MEDIUM);

      // Forward transaction to mac_tx_monitor via analysis port
      mac_mon_port.write(data_sample[i]);
    end
  endtask

endclass
`endif
