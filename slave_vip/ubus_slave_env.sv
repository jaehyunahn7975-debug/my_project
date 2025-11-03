class ubus_slave_env extends uvm_env;
    ubus_transfer	tr; 
// ----------     Create System     ---------- \\
    ubus_slave_agent	slave_agent;
// ----------     UVM Factory       ---------- \\
  `uvm_component_utils(ubus_slave_env)
  
// ----------     Constructor       ---------- \\
  function new(string name="ubus_slave_env", uvm_component parent);
    super.new(name,parent);
  endfunction
  
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
   // tr = ubus_transfer::type_id::create("tr", this);
      slave_agent = ubus_slave_agent::type_id::create("slave_agent",this);
  endfunction
  
endclass



