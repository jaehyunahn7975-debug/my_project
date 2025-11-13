class read_modify_write_seq extends ubus_base_sequence; 
    `uvm_object_utils(read_modify_write_seq)
    //Constructor
    function new(string name="read_modify_write_seq");
	super.new(name);
    endfunction

    ubus_master_read_word_seq	read_byte_seq0;
    ubus_master_write_word_seq	write_byte_seq0;

    rand    bit [15:0]	addr_check;
	    bit [7:0]	m_data0_check;

    virtual task body();
	`uvm_info(get_type_name(), $sformatf("%s starting...", get_sequence_path()), UVM_MEDIUM)
	`uvm_do_with(read_byte_seq0,	{read_byte_seq0.transmit_del == 0;})

	`uvm_do_with(write_byte_seq0,	{write_byte_seq0.addr == addr_check; write_byte_seq0.data[0] == m_data0_check;})
	`uvm_do_with(read_byte_seq0,	{read_byte_seq0.addr == addr_check;})
	addr_check  = read_byte_seq0.rsp.addr;
	m_data0_check  = read_byte_seq0.rsp.data[0];
	assert(m_data0_check == read_byte_seq0.rsp.data[0]) 
	`uvm_info("RMW_SEQ", $sformatf("%0h == %0h", m_data0_check, read_byte_seq0.rsp.data[0]), UVM_MEDIUM)
	else
	`uvm_error(get_type_name(), $sformatf("%s Read Modify Write Read error!\n\t ADDR: %h EXP: %h", get_sequence_path(), addr_check, m_data0_check, read_byte_seq0.rsp.data[0]));
    endtask

endclass
