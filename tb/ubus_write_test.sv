class ubus_write_test extends uvm_test;
    /////////UVM Factory////    
    `uvm_component_utils(ubus_write_test)
    /////Create Environment///
    ubus_env env;
    ///Constructor///
    
    function new(string name, uvm_component parent);
	super.new(name, parent);
    endfunction
    ////component Create&configuration//
    function void build_phase(uvm_phase phase);
	super.build_phase(phase);
	env = ubus_env::type_id::create("env", this);
	uvm_config_db#(uvm_object_wrapper)::set(this, "env.master_env.master_agent.sequencer.run_phase", "default_sequence", ubus_master_write_word_seq::type_id::get());
	uvm_config_db#(uvm_object_wrapper)::set(this, "env.slave_env.slave_agent.sequencer.run_phase", "default_sequence", ubus_slave_sequence::type_id::get());
    endfunction
    
    //presimulation Configuration
    function void end_of_elaboration_phase (uvm_phase phase);
	uvm_top.print_topology();
    endfunction
    //simulation execution
    task run_phase(uvm_phase phase);
//  	phase.raise_objection(this);
//  	#1000ns;
//  	phase.drop_objection(this);
    	`uvm_info("WRT_TST", "Run Phase Check", UVM_MEDIUM)
    endtask

endclass

