class ubus_slave_sequence extends uvm_sequence #(ubus_transfer);
    `uvm_object_utils(ubus_slave_sequence)
    `uvm_declare_p_sequencer(ubus_slave_sequencer)
    int unsigned m_mem[int unsigned];
    ubus_transfer req;
    ubus_transfer rsp;
    int no_wait; 
    function new(string name="ubus_slave_sequence");
	super.new(name);
	req = ubus_transfer::type_id::create("req");
	rsp = ubus_transfer::type_id::create("rsp");
    endfunction
    
    virtual task body();
	forever begin
	    p_sequencer.request_fifo.get(req);
	    if (!uvm_config_db#(int)::get(m_sequencer, "", "no_wait", no_wait)) begin
		no_wait = 0; // default 값
	    end
	    `uvm_info("SLV_SEQ", "SEQUENCE GET DATA", UVM_MEDIUM)
	    start_item(rsp);
	    rsp.addr = req.addr;
	    rsp.size = req.size;
	    rsp.read = req.read;
	    rsp.write= req.write;
	    rsp.data = new[req.size];
	    rsp.error = 0;
	    rsp.state = new[req.size];
	    if (no_wait) begin
		if (!rsp.randomize(state) with {
		    foreach (state[i]) state[i]==0;
		    }) `uvm_error("SLV_SEQ","Randomize Failed")
		end
	    else begin
		if (!rsp.randomize(state))
		    `uvm_error("SLV_SEQ","Randomize Failed")
	    end
	    for (int i = 0; i < req.size; i++) begin
	        if (req.write) begin
		    `uvm_info("SLV_SEQ", "SEQUENCE WRITE DATA BRING", UVM_MEDIUM)
		    m_mem[req.addr + i] = req.data[i];
`uvm_info("SEQ_DEBUG", $sformatf("I am Sequence ID [%0d]. Wrote data to Mem.", get_inst_id()), UVM_NONE)
	        end
	        if (req.read) begin
	    	`uvm_info("SLV_SEQ", "SEQUENCE READ DATA BRING", UVM_MEDIUM)
		   if (!m_mem.exists(req.addr + i)) begin
			m_mem[req.addr + i] = $urandom_range(8'h10, 8'hff);
		   end
			rsp.data[i] = m_mem[req.addr + i];
	        end
	    end
	    `uvm_info("SLV_SEQ", $sformatf("\n%s",rsp.sprint()), UVM_MEDIUM)
	    finish_item(rsp);
	    `uvm_info("SLV_SEQ", "SEQUENCE FINSIH ITEM", UVM_MEDIUM)
	end
	`uvm_info("SLV_SEQ", "RUN Phase Check", UVM_MEDIUM)
    endtask

endclass:ubus_slave_sequence
