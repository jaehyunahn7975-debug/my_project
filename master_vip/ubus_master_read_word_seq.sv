class ubus_master_read_word_seq extends uvm_sequence #(ubus_transfer);
    `uvm_object_utils(ubus_master_read_word_seq)
    rand bit [15:0] addr;
    int num_transactions; 
    int transmit_del;
    
    ubus_transfer req, rsp;

    function new(string name = "ubus_master_read_word_seq");
	super.new(name);
	
	set_automatic_phase_objection(1);
    endfunction
    
    virtual task body();
	req	    = ubus_transfer::type_id::create("req");
	rsp	    = ubus_transfer::type_id::create("rsp");
	    start_item(req);
	    req.randomize() with {
		req.addr    == local::addr;
		req.write   == 0;
		req.read    == 1;
		foreach (req.error[i]) {
			req.error[i] == 0;
		}

	    };
	    `uvm_info("MST_SEQ", $sformatf("\n%s",req.sprint()), UVM_MEDIUM)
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
	
	#10ns;
    endtask

endclass
