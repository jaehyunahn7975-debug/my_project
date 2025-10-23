class ubus_env extends uvm_env;

// ----------     Create System     ---------- \\
  ubus_transfer	tr;

// ----------     UVM Factory       ---------- \\
  `uvm_component_utils(ubus_env)

// ----------     Constructor       ---------- \\
  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    tr = ubus_transfer::type_id::create("tr",this);
  endfunction

endclass


