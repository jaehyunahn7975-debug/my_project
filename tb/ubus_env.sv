class ubus_env extends uvm_env;

    ubus_master_env master_env;
    ubus_slave_env slave_env;
    ubus_scoreboard sb;

    `uvm_component_utils(ubus_env);

    function new(string name = "ubus_env", uvm_component parent = null);
	super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
	super.build_phase(phase);
	master_env = ubus_master_env::type_id::create("master_env", this);
	slave_env  = ubus_slave_env::type_id::create("slave_env", this);
	sb	   = ubus_scoreboard::type_id::create("ubus_scoreboard", this);
    endfunction

    function void connect_phase(uvm_phase phase);
	super.connect_phase(phase);
	master_env.master_agent.monitor.item_collected_port.connect(sb.item_collected_export);
    	//slave_env.slave_agent.monitor.item_collected_port.connect(sb.item_collected_export);
	`uvm_info("ENV.CONNECT", $sformatf("Connect Master -> SB : %s -> %s", master_env.master_agent.monitor.item_collected_port.get_full_name(), sb.item_collected_export.get_full_name()), UVM_LOW);
	`uvm_info("ENV.CONNECT", $sformatf("Connect Slave -> SB : %s -> %s", slave_env.slave_agent.monitor.item_collected_port.get_full_name(), sb.item_collected_export.get_full_name()), UVM_LOW);
    endfunction

endclass
