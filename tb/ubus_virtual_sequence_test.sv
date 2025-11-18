class ubus_virtual_sequence_test extends uvm_test;
    //UVM Factory//
    `uvm_component_utils(ubus_virtual_sequence_test)
    //Create Environment//
    ubus_env		    env;
    ubus_virtual_sequence   virtual_sequence;
    ubus_slave_sequence	    s_slave_seq;
    //Constructor
    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction
    //component creation&configuration
    function void build_phase(uvm_phase phase);
	super.build_phase(phase);
	env = ubus_env::type_id::create("env", this);

	virtual_sequence = ubus_virtual_sequence::type_id::create("virtual_sequence");
//	uvm_config_db#(uvm_object_wrapper)::set(this, "env.master_env.master_agent.sequencer.run_phase", "default_sequence", ubus_master_read_word_seq::type_id::get());
//
	s_slave_seq = ubus_slave_sequence::type_id::create("s_slave_seq");
	virtual_sequence.s_slave_seq = s_slave_seq;
	uvm_config_db#(ubus_slave_sequence)::set(this, "env.scoreboard", "slv_seq_handle", virtual_sequence.s_slave_seq);
    endfunction
    
    //presimulation Configuration
    function void end_of_elaboration_phase (uvm_phase phase);
	uvm_top.print_topology();
    endfunction
    //simulation execution
    task run_phase(uvm_phase phase);
	phase.raise_objection(this);
	virtual_sequence.start(env.virtual_sequencer);
	phase.drop_objection(this);
	`uvm_info("VIRTUAL_TST", "Run Phase Check", UVM_MEDIUM)
    endtask

endclass
