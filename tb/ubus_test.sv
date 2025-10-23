class test_base extends uvm_test;
    `uvm_component_utils(test_base)
    ubus_env env;

// ----------    Constructor       ---------- \\
    function new(string name="test_base", uvm_component parent=null);
     super.new(name, parent);
    endfunction

// ---------- Component Creation   ---------- \\
// ----------   Configuration      ---------- \\
    function void build_phase(uvm_phase phase);
      super.build_phase(phase);
      env = ubus_env::type_id::create("env", this);
    endfunction

// ---------- Start simulation Phase ---------- \\
    function void start_of_simulation_phase(uvm_phase phase);
      super.start_of_simulation_phase(phase);
      if (env != null && env.tr != null)
	env.tr.randomize();
	env.tr.print();
      uvm_root::get().print_topology();
    endfunction

endclass
