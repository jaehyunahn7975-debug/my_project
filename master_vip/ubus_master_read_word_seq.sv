class ubus_master_read_word_seq extends uvm_sequence #(ubus_transfer);
    `uvm_object_utils(ubus_master_read_word_seq)
    rand bit [15:0] addr;
    int num_transactions; 
    int transmit_del;
    
    ubus_transfer req, rsp;

    function new(string name = "ubus_master_read_word_seq");
	super.new(name);
	if (!uvm_config_db#(int)::get(m_sequencer, "", "num_transactions", num_transactions)) begin
            `uvm_fatal("NO_CONFIG", "Failed to get num_transactions from config_db")
	end
	
	set_automatic_phase_objection(1);
    endfunction
    
    virtual task body();
	req	    = ubus_transfer::type_id::create("req");
	rsp	    = ubus_transfer::type_id::create("rsp");
//	repeat (num_transactions) begin
	    start_item(req);
	    req.randomize() with {
		req.addr    == local::addr;
		req.write   == 0;
		req.read    == 1;
		req.error   == 0;
	    };
	    req.print();
	    finish_item(req);
	    get_response(rsp);
	    `uvm_info("MST_SEQ", $sformatf("READ : addr = 0x%0h, size = %0d, data = %p", rsp.addr, rsp.size, rsp.data), UVM_MEDIUM)

//	end
//	
//	req.addr    = start_addr;
//	req.size    = 4;
//	req.write   = 0;
//	req.read    = 1;
//	req.data    = new[4];
//	req.error   = 0;
	
//	start_item(req);
//	`uvm_info("MST_SEQ", "SEQUENCE BEFORE FINISH ITEM", UVM_MEDIUM)
//	finish_item(req);
//	`uvm_info("MST_SEQ", "SEQUENCE AFTER FINISH ITEM", UVM_MEDIUM)
	
  	#100ns;
    endtask

endclass
