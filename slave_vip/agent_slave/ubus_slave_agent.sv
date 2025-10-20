typedef class ubus_slave_monitor;

class ubus_slave_agent extends uvm_agent;
  `uvm_component_utils(ubus_slave_agent)

  virtual ubus_if slave_vif;
  ubus_slave_monitor mon;
  uvm_analysis_port#(ubus_item) analysis_port;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    uvm_config_db#(virtual ubus_if)::get(this, "", "vif", slave_vif);
    mon = ubus_slave_monitor::type_id::create("mon", this);
    analysis_port = new("analysis_port", this);
  endfunction

  function void connect_phase(uvm_phase phase);
    mon.analysis_port.connect(analysis_port);
  endfunction
endclass

class ubus_slave_monitor extends uvm_monitor;
  virtual ubus_if slave_vif;
  uvm_analysis_port#(ubus_item) analysis_port;
  `uvm_component_utils(ubus_slave_monitor)

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    uvm_config_db#(virtual ubus_if)::get(this, "", "vif", slave_vif);
    analysis_port = new("analysis_port", this);
  endfunction

  task run_phase(uvm_phase phase);
    ubus_item tr;
    forever begin
      @(posedge slave_vif.clk);
      // Observe responses or accepted requests
      if (slave_vif.valid && slave_vif.ready) begin
        tr = ubus_item::type_id::create("tr", this);
        tr.addr   = slave_vif.addr;
        tr.data   = slave_vif.wdata;
        tr.is_read = slave_vif.read;
        analysis_port.write(tr);
      end
    end
  endtask
endclass


