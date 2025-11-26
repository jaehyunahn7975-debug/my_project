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
   
    virtual function bit is_error_condition(ubus_transfer req, int unsigned idx);
    int point;
    point = req.addr + idx;

    if (req.addr > 16'hFFFF)
	    return 1'b1;
    if (!(req.size inside {1,2,4,8}))
	    return 1'b1;
    if (point > 16'hFFFF)
	    return 1'b1;

    return 1'b0;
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
	    rsp.error = new[req.size];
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

		if (is_error_condition(req, i)) begin
		    rsp.error[i] = 1'b1;
		    `uvm_info("SLV_SEQ", $sformatf("INjecting ERROR for addr=0x%0h beat=%0d", req.addr + i, i), UVM_MEDIUM)
		    break;
		end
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
