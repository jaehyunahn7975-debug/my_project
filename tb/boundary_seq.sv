class boundary_seq extends ubus_base_sequence;
    `uvm_object_utils(boundary_seq)

    function new(string name = "boundary_seq");
	super.new(name);
    endfunction

    incr_read_byte_seq	read0;
    incr_write_byte_seq	write0;
    rand bit [15:0] start_address = 16'hffff;

    virtual task body();
	
	`uvm_do_with(read0,	{ count == 1; start_address == local::start_address; })
	`uvm_do_with(write0,	{ count == 1; start_address == local::start_address; })
    endtask
endclass
