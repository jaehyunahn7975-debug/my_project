class ubus_virtual_sequence extends uvm_sequence;
    `uvm_object_utils(ubus_virtual_sequence)
    `uvm_declare_p_sequencer(ubus_virtual_sequencer)

    incr_read_byte_seq		m_incr_read_seq;
    incr_write_byte_seq		m_incr_write_seq;
    incr_read_write_read_seq	m_incr_rwr_seq;
    read_modify_write_seq	m_rmw_seq;
    ubus_slave_sequence		s_slave_seq;
    boundary_seq		m_boundary_seq;

    int num_write_trans=1; 
    int num_read_trans=1; 
    int num_inc_write_trans; 
    int num_inc_read_trans; 
    //Constructor
    function new(string name="ubus_virtual_sequence");
	super.new(name);
//          `uvm_fatal("NO_CONFIG", "Failed to get num_transactions from config_db")
	//CREATE ALL SEQUENCE
	m_incr_read_seq	    = incr_read_byte_seq::type_id::create("m_incr_read_seq");
	if (!m_incr_read_seq.randomize())
	`uvm_fatal("READ", "Sequence randomization failed")
	m_incr_write_seq    = incr_write_byte_seq::type_id::create("m_incr_write_seq");
	if (!m_incr_write_seq.randomize())
	`uvm_fatal("WRITE", "Sequence randomization failed")
	m_incr_rwr_seq	    = incr_read_write_read_seq::type_id::create("m_incr_rwr_seq");
	m_rmw_seq	    = read_modify_write_seq::type_id::create("m_incr_rwr_seq");
	s_slave_seq	    = ubus_slave_sequence::type_id::create("s_slave_seq");
	m_boundary_seq	    = boundary_seq::type_id::create("m_boundary_seq");

    endfunction
 
    virtual task body();
	//SLAVE SEQUENCE START
	`uvm_info("VIRTUAL_SEQ", "START SLAVE SEQUENCE", UVM_MEDIUM)
	fork
	    s_slave_seq.start(p_sequencer.slave_sequencer);
	join_none

	//MASTER INCR WRITE START
	`uvm_info("VIRTUAL_SEQ", "START WRITE SEQUENCE", UVM_MEDIUM)
	if (!uvm_config_db#(int)::get(m_sequencer, "", "num_write_trans", num_write_trans)) begin	
	    `uvm_info("VIRTUAL_SEQ", "No WRITE_COUNT SET", UVM_MEDIUM)
	end

	if (uvm_config_db#(int)::get(m_sequencer, "", "num_inc_write_trans", num_inc_write_trans)) begin
	    repeat (num_write_trans) begin
		m_incr_write_seq.randomize() with { count == num_inc_write_trans;};
		m_incr_write_seq.start(p_sequencer.master_sequencer);
	    end
	end
	else begin
	    `uvm_info("VIRTUAL_SEQ", "No INC_WRITE_COUNT SET", UVM_MEDIUM)
	    repeat (num_write_trans) begin
		m_incr_write_seq.randomize();
		m_incr_write_seq.start(p_sequencer.master_sequencer);
	    end
	end

	//MASTER INCR READ START
	`uvm_info("VIRTUAL_SEQ", "START READ SEQUENCE", UVM_MEDIUM)
	if (!uvm_config_db#(int)::get(m_sequencer, "", "num_read_trans", num_read_trans)) begin
	    `uvm_info("VIRTUAL_SEQ", "No READ_COUNT SET", UVM_MEDIUM)
	end
	if (uvm_config_db#(int)::get(m_sequencer, "", "num_inc_read_trans", num_inc_read_trans)) begin
	    repeat (num_read_trans) begin
		m_incr_read_seq.randomize() with { count == num_inc_read_trans;};
		m_incr_read_seq.start(p_sequencer.master_sequencer);
	    end
	end
	else begin
	    `uvm_info("VIRTUAL_SEQ", "No INC_READ_COUNT SET", UVM_MEDIUM)
	    repeat (num_read_trans) begin
		m_incr_write_seq.randomize();
		m_incr_read_seq.start(p_sequencer.master_sequencer);
	    end
	end

	//MASTER READ-WRITE-READ START
	`uvm_info("VIRTUAL_SEQ", "START RWR SEQUENCE", UVM_MEDIUM)
	m_incr_rwr_seq.start(p_sequencer.master_sequencer);

	//MASTER READ-MODIFIED-WRITE START
	`uvm_info("VIRTUAL_SEQ", "START RMW SEQUENCE", UVM_MEDIUM)
	m_rmw_seq.start(p_sequencer.master_sequencer);

	//boundary sequence start
	repeat(5) begin
	`uvm_info("VIRTUAL_SEQ", "START BOUNDARY SEQUENCE", UVM_MEDIUM)
	m_boundary_seq.start(p_sequencer.master_sequencer);
	end
	m_incr_read_seq.start(p_sequencer.master_sequencer);
    endtask

endclass
