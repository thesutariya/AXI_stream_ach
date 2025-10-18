`ifndef CONVERSION_CLASS_SV
`define CONVERSION_CLASS_SV

//--------------------------------------------
// Class : conversion_class
// Purpose: Convert MAC packets to AXI Stream data
//--------------------------------------------
class conversion_class extends axi_str_mas_base_sequence #(32, 32);
  `uvm_object_utils(conversion_class)

  // Upstream MAC sequencer
  uvm_sequencer #(mac_tx_seqs_item) up_seqr;

  // Sequence items
  mac_tx_seqs_item                   mac_pkt;
  axi_str_mas_seq_item #(DATA_SIZE, USER_SIZE) req;

  // Flattened data queue
  bit [(DATA_SIZE-1):0] data_q[$];

  //--------------------------------------------
  // Constructor
  //--------------------------------------------
  function new(string name = "conversion_class");
    super.new(name);
  endfunction

  //--------------------------------------------
  // Convert MAC fields to AXI data words
  //--------------------------------------------
  function void convert_mac_to_data();
    data_q = {>>{
      mac_pkt.da,
      mac_pkt.sa,
      mac_pkt.tci_vlan,
      mac_pkt.etype,
      mac_pkt.payload,
      mac_pkt.fcs
    }};
  endfunction

  //--------------------------------------------
  // Manual receive_item() function
/*  //--------------------------------------------
  task receive_item(mac_tx_seqs_item item);
    this.mac_pkt = item;

    // Convert data
    convert_mac_to_data();

    `uvm_create(req)
    start_item(req);

    // Randomize and map data into AXI transaction
    if (!req.randomize() with {
          total_bytes == data_q.size() * (DATA_SIZE / 8);
          foreach (data_q[i]) { tdata_q[i] == data_q[i]; }
        })
      `uvm_error("CONVERSION_CLASS", "AXI STREAM randomization failed")

    `uvm_info("CONVERSION_CLASS",
              $sformatf("Converted MAC?AXI | MAC size=%0d | tdata_q size=%0d",
                        data_q.size(), req.tdata_q.size()),
              UVM_LOW)

    finish_item(req);
  endtask : receive_item
 */
  //--------------------------------------------
  // Main body task
  //--------------------------------------------
 virtual task body();
    mac_pkt =  mac_tx_seqs_item::type_id::create("mac_pkt");

    forever begin
      // 1. Get MAC packet from upstream sequencer
      up_seqr.get_next_item(mac_pkt);
      mac_pkt.print();

      // 2. Create AXI Stream transaction
      `uvm_create(req)
       req.print();
      $display("req after create");
      start_item(req);
      $display("req after start");


      // 3. Convert MAC fields to data bytes
      convert_mac_to_data();
      $display("after convert");
        req.data_rand.constraint_mode(0);
      // 4. Randomize AXI request with constraints
      if (!req.randomize() with {
            total_bytes == data_q.size()*(DATA_SIZE / 8);
            foreach (data_q[i]) { tdata_q[i] == data_q[i]; }
          })
        `uvm_error(get_full_name(), "AXI STREAM RANDOMIZATION FAILED")
       $display("after rendomize");
      `uvm_info("MAC_TO_AXI_SEQ", $sformatf("MAC size=%0d | data_q size=%0d | tdata_q size=%0d",data_q.size(), data_q.size(), req.tdata_q.size()), UVM_LOW)
       $display("afte info");

      finish_item(req);
      up_seqr.item_done();
    end
  endtask : body
 
endclass

`endif // CONVERSION_CLASS_SV

