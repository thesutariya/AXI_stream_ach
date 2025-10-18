////////////////////////////////////////////////////////////////////////////////////////////////
// File Name: mac_tx_seqs.sv
//   Author Name: Utsav Sutariya
//     Class Name: mac_tx_seqs
//        Description: it is used for randomize mac_tx_seqs_item's transaction 
//           Date : 30/09/2025
////////////////////////////////////////////////////////////////////////////////////////////////


`ifndef MAC_TX_SEQS_SV
`define MAC_TX_SEQS_SV



class mac_tx_seqs #(type T = mac_tx_seqs_item) extends uvm_sequence#(T);

  `uvm_object_utils(mac_tx_seqs)

  function new(string name = "mac_tx_seqs");
    super.new(name);
  endfunction

  virtual task body();
    mac_tx_seqs_item req;
  //  conversion_sequence conversion_seq;  // corrected name with underscore

    //wait_for_grant();

    repeat (1) begin
      req = mac_tx_seqs_item::type_id::create("req");
      start_item(req);

	if (!req.randomize()) begin
  		`uvm_error(get_name(), "Transaction randomization failed!")
	end

	`uvm_info(get_name(), "Generated Transaction:", UVM_LOW)
	req.print();  // Prints all fields in nice UVM table format
     
            finish_item(req);

   //   conversion_seq = conversion_sequence::type_id::create("conversion_seq");
   //   conversion_seq.layerseqitem = req;  // Use mac_tx_seqs_item here as layerseqitem

    //  conversion_seq.start(this);

  //    wait_for_item_done();
    end 
  endtask

endclass

`endif

