class incr_write_byte_seq extends ubus_base_sequence; 
    `uvm_object_utils(incr_write_byte_seq)
    //Constructor
    function new(string name="incr_write_byte_seq");
	super.new(name);
    endfunction

    ubus_master_write_word_seq	master_write_word_seq0 = null;

    rand bit [15:0]	start_address;
    rand int unsigned	count;
    constraint	count_ct    {count > 0; count < 20;}
//  constraint	count_ct    {count == 1;}

    virtual task body();
	`uvm_info(get_type_name(), $sformatf("%s starting with count = %0d", get_sequence_path(), count), UVM_MEDIUM)
	repeat(count) begin
	    `uvm_do_with(master_write_word_seq0, {master_write_word_seq0.addr == start_address;})
	    start_address++;
	end
    endtask

endclass
