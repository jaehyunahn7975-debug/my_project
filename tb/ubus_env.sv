class ubus_env extends uvm_env;

    ubus_master_env master_env;
    ubus_slave_env slave_env;
    ubus_scoreboard scoreboard;
    ubus_virtual_sequencer  virtual_sequencer;
    ubus_coverage cov;
    `uvm_component_utils(ubus_env)

    function new(string name = "ubus_env", uvm_component parent = null);
	super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
	super.build_phase(phase);
	master_env = ubus_master_env::type_id::create("master_env", this);
	slave_env  = ubus_slave_env::type_id::create("slave_env", this);
	scoreboard	   = ubus_scoreboard::type_id::create("scoreboard", this);
	virtual_sequencer = ubus_virtual_sequencer::type_id::create("virtual_sequencer", this);
	cov = ubus_coverage::type_id::create("cov", this);
    endfunction

    function void connect_phase(uvm_phase phase);
	super.connect_phase(phase);
	//master monitor -> exp
	master_env.master_agent.monitor.item_collected_port.connect(scoreboard.exp_imp);
	`uvm_info("ENV.CONNECT", $sformatf("Connect Master -> SB : %s -> %s", master_env.master_agent.monitor.item_collected_port.get_full_name(), scoreboard.exp_imp.get_full_name()), UVM_LOW);
//slave monitor -> act
    	slave_env.slave_agent.monitor.item_collected_port.connect(scoreboard.act_imp);
	`uvm_info("ENV.CONNECT", $sformatf("Connect Slave -> SB : %s -> %s", slave_env.slave_agent.monitor.item_collected_port.get_full_name(), scoreboard.act_imp.get_full_name()), UVM_LOW);
	virtual_sequencer.master_sequencer = master_env.master_agent.sequencer;
	virtual_sequencer.slave_sequencer = slave_env.slave_agent.sequencer;
	slave_env.slave_agent.monitor.item_collected_port.connect(cov.analysis_export);
	master_env.master_agent.monitor.item_collected_port.connect(cov.analysis_export);
    endfunction

endclass
