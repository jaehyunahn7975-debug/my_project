class ubus_env extends uvm_env;

    ubus_master_env master_env;
    ubus_slave_env slave_env;

    `uvm_component_utils(ubus_env);

    function new(string name = "ubus_env", uvm_component parent = null);
	super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
	super.build_phase(phase);
	master_env = ubus_master_env::type_id::create("master_env", this);
	slave_env = ubus_slave_env::type_id::create("slave_env", this);
    endfunction

endclass
