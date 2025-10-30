class ubus_slave_monitor extends uvm_monitor;
  `uvm_component_utils(ubus_slave_monitor)

  ubus_transfer req;
  virtual ubus_if vif;
  uvm_analysis_port #(ubus_transfer) request_aport;
  function new(string name, uvm_component parent);
    super.new(name, parent);
    `uvm_info("TRACE", $sformatf("%m"), UVM_HIGH);
  endfunction: new

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    request_aport = new("request_aport", this);
    req = ubus_transfer::type_id::create("req");
    if (!uvm_config_db#(virtual ubus_if)::get(this, "","vif", vif))
    `uvm_fatal("NOVIF", "virtual interface not set for monitor");
  endfunction

  task run_phase(uvm_phase phase);
    forever begin
    @(posedge vif.ubus_clock);
    req.addr = vif.ubus_addr;
    req.size = vif.ubus_size;
    req.error= 0;
    request_aport.write(req);
    `uvm_info("MONITOR", $sformatf("Monitored request addr=%0h size=%0d", req.addr, req.size), UVM_LOW)
    end
  endtask

endclass: ubus_slave_monitor
