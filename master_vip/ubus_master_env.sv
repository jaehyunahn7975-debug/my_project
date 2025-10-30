class ubus_env extends uvm_env;
  `uvm_component_utils(ubus_env)
  
  function new(string name = "ubus_env", uvm_component parent = null);
    super.new(name, parent);
  endfunction
endclass

class ubus_master_env extends uvm_env;

// ----------     Create System     ---------//
  ubus_master_agent master_agent;

// ----------     UVM Factory       ---------- \\
  `uvm_component_utils(ubus_master_env)

// ----------     Constructor       ---------- \\
  function new(string name = "ubus_master_env", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    master_agent = ubus_master_agent::type_id::create("master_agent", this);
  endfunction

endclass


