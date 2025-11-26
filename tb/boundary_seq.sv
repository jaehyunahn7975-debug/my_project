class boundary_seq extends ubus_base_sequence;
    `uvm_object_utils(boundary_seq)

    function new(string name = "boundary_seq");
	super.new(name);
    endfunction

    rand bit [15:0] start_address = 16'h1000;

    virtual task body();
	ubus_transfer req,rsp;
	req = ubus_transfer::type_id::create("req");
	rsp = ubus_transfer::type_id::create("rsp");
	start_item(req);

	req.addr = 16'hFFFE;
	req.size = 4;
	req.read = 1'b1;
	req.write = 1'b0;
	foreach (req.error[i])
		req.error[i] = 0;

	finish_item(req);

	get_response(rsp);
	`uvm_info("MST_ERR_SEQ", $sformatf("READ : addr = 0x%0h size = %0d data = %p error = %0p", rsp.addr, rsp.size, rsp.data, rsp.error), UVM_MEDIUM)
    endtask
endclass
