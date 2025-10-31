class ubus_slave_agent extends uvm_agent;
  `uvm_component_utils(ubus_slave_agent)

  ubus_slave_sequencer	    sequencer;
  ubus_slave_driver	    driver;
  ubus_slave_monitor	    monitor;

  function new(string name, uvm_component parent);
    super.new(name, parent);
    `uvm_info("TRACE", $sformatf("%m"), UVM_HIGH);
  endfunction: new

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    `uvm_info("TRACE", $sformatf("%m"), UVM_HIGH);
    sequencer = ubus_slave_sequencer::type_id::create("sequencer", this);
    driver = ubus_slave_driver::type_id::create("driver", this);
    monitor = ubus_slave_monitor::type_id::create("monitor", this);
  endfunction: build_phase

  virtual function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    `uvm_info("TRACE", $sformatf("%m"), UVM_HIGH);
    driver.seq_item_port.connect(sequencer.seq_item_export);
  endfunction: connect_phase

endclass: ubus_slave_agent
