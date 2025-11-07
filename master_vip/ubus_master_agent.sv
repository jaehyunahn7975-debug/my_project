class ubus_master_agent extends uvm_agent;
    //---------------UVM Factory--------//
    `uvm_component_utils(ubus_master_agent)

    //-----------	Create Envirionmnet	----//
    ubus_master_sequencer   sequencer;
    ubus_master_driver	    driver;
    ubus_master_monitor	    monitor;

    //----------	constructor	-----//
    function new(string name, uvm_component parent);
	super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
	super.build_phase(phase);
	sequencer   = ubus_master_sequencer::type_id::create("sequencer", this);
	driver	    = ubus_master_driver::type_id::create("driver", this);
	monitor	    = ubus_master_monitor::type_id::create("monitor", this);
    endfunction

    function void connect_phase(uvm_phase phase);
	super.connect_phase(phase);
	driver.seq_item_port.connect(sequencer.seq_item_export);
    endfunction

endclass
