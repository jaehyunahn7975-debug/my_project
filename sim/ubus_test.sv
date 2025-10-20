program automatic ubus_test;
  import uvm_pkg::*;
  `include "uvm_macros.svh"
  import ubus_pkg::*;

  class ubus_simple_seq extends uvm_sequence#(ubus_item);
    `uvm_object_utils(ubus_simple_seq)
    function new(string name="ubus_simple_seq"); super.new(name); endfunction
    task body();
      ubus_item tr;
      foreach (int'(i)[0:9]) begin
        tr = ubus_item::type_id::create("tr");
        tr.addr = i*4;
        tr.data = i;
        tr.is_read = (i%2==0);
        start_item(tr);
        finish_item(tr);
      end
    endtask
  endclass

  class ubus_test_base extends uvm_test;
    `uvm_component_utils(ubus_test_base)
    ubus_env env;
    virtual ubus_if vif;
    function new(string name, uvm_component parent); super.new(name,parent); endfunction
    function void build_phase(uvm_phase phase);
      super.build_phase(phase);
      env = ubus_env::type_id::create("env", this);
      uvm_resource_db#(virtual ubus_if)::read_by_type("ubus_vif", vif, this);
      uvm_config_db#(virtual ubus_if)::set(this, "env.m_agt", "vif", vif);
      uvm_config_db#(virtual ubus_if)::set(this, "env.s_agt", "vif", vif);
    endfunction
    task main_phase(uvm_phase phase);
      ubus_simple_seq seq = ubus_simple_seq::type_id::create("seq");
      phase.raise_objection(this);
      seq.start(env.m_agt.sqr);
      phase.drop_objection(this);
    endtask
  endclass

  initial begin
    uvm_resource_db#(virtual ubus_if)::set("ubus_vif", "", ubus_test_top.ubus);
    run_test("ubus_test_base");
  end
endprogram


