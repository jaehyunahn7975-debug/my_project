class ubus_master_write_word_seq extends uvm_sequence #(ubus_transfer);
	`uvm_object_utils(ubus_master_write_word_seq)
	
	function new(string name = "ubus_master_write_word_seq");
		super.new(name);
	endfunction

	virtual task body();
	`uvm_do_with(req, {
		req.addr == addr;
		req.size == 4;
		req.write == 1;
		req.read == 0;
		req.data.size() == 4;
		req.data[0] == data[0];
		req.data[1] == data[1];
		req.data[2] == data[2];
		req.data[3] == data[3];
		req.error == 0;})
		`uvm_info("MSTR_SEQ", $sformatf("WRITE:addr=0x%0h, size=%0d, data = %0p", req.addr, req.size, req.data), UVM_LOW)

	endtask
endclass
