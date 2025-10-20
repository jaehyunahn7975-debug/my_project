typedef class ubus_master_driver;
typedef class ubus_master_monitor;

class ubus_master_agent extends uvm_agent;
  `uvm_component_utils(ubus_master_agent)

  typedef uvm_sequencer#(ubus_item) ubus_sequencer;

  virtual ubus_if master_vif;
  ubus_sequencer  sqr;
  ubus_master_driver drv;
  ubus_master_monitor mon;

  uvm_analysis_port#(ubus_item) analysis_port;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    uvm_config_db#(virtual ubus_if)::get(this, "", "vif", master_vif);
    if (is_active == UVM_ACTIVE) begin
      sqr = ubus_sequencer::type_id::create("sqr", this);
      drv = ubus_master_driver::type_id::create("drv", this);
    end
    mon = ubus_master_monitor::type_id::create("mon", this);
    analysis_port = new("analysis_port", this);
  endfunction

  function void connect_phase(uvm_phase phase);
    if (is_active == UVM_ACTIVE) begin
      drv.seq_item_port.connect(sqr.seq_item_export);
    end
    mon.analysis_port.connect(analysis_port);
  endfunction
endclass

class ubus_master_driver extends uvm_driver#(ubus_item);
  virtual ubus_if master_vif;
  `uvm_component_utils(ubus_master_driver)

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    uvm_config_db#(virtual ubus_if)::get(this, "", "vif", master_vif);
  endfunction

  task run_phase(uvm_phase phase);
    forever begin
      seq_item_port.get_next_item(req);
      drive(req);
      seq_item_port.item_done();
    end
  endtask

  task drive(ubus_item tr);
    // Simple handshake: valid/ready
    master_vif.mst_cb.addr  <= tr.addr;
    master_vif.mst_cb.wdata <= tr.data;
    master_vif.mst_cb.read  <= tr.is_read;
    master_vif.mst_cb.write <= ~tr.is_read;
    master_vif.mst_cb.valid <= 1'b1;
    do @(master_vif.mst_cb); while (!master_vif.mst_cb.ready);
    master_vif.mst_cb.valid <= 1'b0;
  endtask
endclass

class ubus_master_monitor extends uvm_monitor;
  virtual ubus_if master_vif;
  uvm_analysis_port#(ubus_item) analysis_port;
  `uvm_component_utils(ubus_master_monitor)

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    uvm_config_db#(virtual ubus_if)::get(this, "", "vif", master_vif);
    analysis_port = new("analysis_port", this);
  endfunction

  task run_phase(uvm_phase phase);
    ubus_item tr;
    forever begin
      @(posedge master_vif.clk);
      if (master_vif.valid && master_vif.ready) begin
        tr = ubus_item::type_id::create("tr", this);
        tr.addr   = master_vif.addr;
        tr.data   = master_vif.wdata;
        tr.is_read = master_vif.read;
        analysis_port.write(tr);
      end
    end
  endtask
endclass


