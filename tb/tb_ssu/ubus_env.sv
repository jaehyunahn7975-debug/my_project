class ubus_env extends uvm_env;
  `uvm_component_utils(ubus_env)

  ubus_master_agent m_agt;
  ubus_slave_agent  s_agt;

  uvm_tlm_analysis_fifo#(ubus_item) master2sb;
  uvm_tlm_analysis_fifo#(ubus_item) slave2sb;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    m_agt = ubus_master_agent::type_id::create("m_agt", this);
    s_agt = ubus_slave_agent::type_id::create("s_agt", this);
    master2sb = new("master2sb", this);
    slave2sb  = new("slave2sb", this);
  endfunction

  function void connect_phase(uvm_phase phase);
    m_agt.analysis_port.connect(master2sb.analysis_export);
    s_agt.analysis_port.connect(slave2sb.analysis_export);
  endfunction
endclass


