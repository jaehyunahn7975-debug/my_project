class ubus_master_write_word_seq extends uvm_sequence #(ubus_transfer);
    `uvm_object_utils(ubus_master_write_word_seq)
	
    rand bit [15:0]	addr;
    rand bit [7:0]	data[4];
    int num_transactions; 
    
    ubus_transfer	req;

    function new(string name = "ubus_master_write_word_seq");
    	super.new(name);
	if (!uvm_config_db#(int)::get(m_sequencer, "", "num_transactions", num_transactions)) begin
            `uvm_fatal("NO_CONFIG", "Failed to get num_transactions from config_db")
        end
	set_automatic_phase_objection(1);
    endfunction
    
    virtual task body();
	req = ubus_transfer::type_id::create("req");
//	repeat (num_transactions) begin
	    start_item(req);
	    req.randomize();
	    req.write	= 1;
	    req.read	= 0;
	    req.error   = 0;
	    req.print();
	    finish_item(req);
	    get_response(rsp);
	    `uvm_info("MSTR_SEQ", $sformatf("WRITE:addr=0x%0h, size=%0d, data = %0p", req.addr, req.size, req.data), UVM_MEDIUM)
//	end
//	start_item(req);
//	req.addr    = addr;
//	req.size    = 4;
//	req.write   = 1;
//	req.read    = 0;
//	req.data    = new[4];
//	req.data[0] = data[0];
//	req.data[1] = data[1];
//	req.data[2] = data[2];
//	req.data[3] = data[3];
//	req.error   = 0;
//	finish_item(req);
  	#100ns;
    endtask
endclass
